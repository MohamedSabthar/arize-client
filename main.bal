import ballerina/ai;
import ballerina/io;

ai:Wso2ModelProvider modelProvider = check ai:getDefaultModelProvider();

public function main() returns error? {
    Client cp = check new ("http://localhost:6006");
    SpansResponseBody body = check cp->/v1/projects/["MY-Agent-Project"]/spans();
    Span[] spans = body.data;

    foreach Span span in spans {
        map<anydata>? attributes = span.attributes;
        string spanKind = span.span_kind;
        if spanKind == "LLM" && attributes is map<anydata> {
        
            io:println("Input Messages: ", attributes);
            // record {|int score; string explanation;|} relavance = check modelProvider->generate(``);
            // SpanAnnotationData spanAnnoationData = {
            //     name: "Tool selection relevance",
            //     annotator_kind: "LLM",
            //     span_id: span.context.span_id,
            //     result: {
            //         label: "Relavance",
            //         explanation: relavance.explanation,
            //         score: <decimal>relavance.score
            //     }
            // };
            // AnnotateSpansRequestBody req = {
            //     data: [
            //         spanAnnoationData
            //     ]
            // };
            // var _ = check cp->/v1/span_annotations.post(req);
            io:println("Annotated span with ID: ", span.id);
        }
    }
}
