package util;

import java.nio.charset.StandardCharsets;
import java.util.HashMap;

import com.amazonaws.auth.AWSStaticCredentialsProvider;
import com.amazonaws.auth.BasicAWSCredentials;
import com.amazonaws.services.lambda.AWSLambda;
import com.amazonaws.services.lambda.AWSLambdaClientBuilder;
import com.amazonaws.services.lambda.model.InvokeRequest;
import com.amazonaws.services.lambda.model.InvokeResult;

public class LambdaTriggerUtil {

    private static final String ACCESS_KEY = "YOUR_ACCESS_KEY";
    private static final String SECRET_KEY = "YOUR_SECRET_KEY";
    private static final String REGION = "ap-south-1";
    private static final String FUNCTION_NAME = "your-lambda-function-name";

    public static void notifyAdmin(String email, String message) throws Exception {
        BasicAWSCredentials creds = new BasicAWSCredentials(ACCESS_KEY, SECRET_KEY);
        AWSLambda lambdaClient = AWSLambdaClientBuilder.standard()
                .withRegion(REGION)
                .withCredentials(new AWSStaticCredentialsProvider(creds))
                .build();

        String payload = String.format("{\"email\": \"%s\", \"message\": \"%s\"}", email, message);

        InvokeRequest request = new InvokeRequest()
                .withFunctionName(FUNCTION_NAME)
                .withPayload(payload);

        InvokeResult result = lambdaClient.invoke(request);
        String responseJson = new String(result.getPayload().array(), StandardCharsets.UTF_8);
        System.out.println("Lambda response: " + responseJson);
    }
}
