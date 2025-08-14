package util;

import java.io.File;
import java.io.FileInputStream;
import java.io.InputStream;
import java.util.UUID;

import com.amazonaws.auth.AWSStaticCredentialsProvider;
import com.amazonaws.auth.BasicAWSCredentials;
import com.amazonaws.services.s3.AmazonS3;
import com.amazonaws.services.s3.AmazonS3ClientBuilder;
import com.amazonaws.services.s3.model.*;

public class S3UploadUtil {

    private static final String BUCKET_NAME = "your-s3-bucket-name";
    private static final String REGION = "ap-south-1"; // replace with your AWS region
    private static final String ACCESS_KEY = "YOUR_ACCESS_KEY";
    private static final String SECRET_KEY = "YOUR_SECRET_KEY";

    private static AmazonS3 s3Client;

    static {
        BasicAWSCredentials awsCreds = new BasicAWSCredentials(ACCESS_KEY, SECRET_KEY);
        s3Client = AmazonS3ClientBuilder.standard()
            .withRegion(REGION)
            .withCredentials(new AWSStaticCredentialsProvider(awsCreds))
            .build();
    }

    public static String uploadFile(File file) throws Exception {
        String key = "complaints/" + UUID.randomUUID() + "_" + file.getName();

        try (InputStream inputStream = new FileInputStream(file)) {
            ObjectMetadata metadata = new ObjectMetadata();
            metadata.setContentLength(file.length());

            PutObjectRequest request = new PutObjectRequest(BUCKET_NAME, key, inputStream, metadata)
                .withCannedAcl(CannedAccessControlList.PublicRead);

            s3Client.putObject(request);
            return s3Client.getUrl(BUCKET_NAME, key).toString();
        }
    }
}
