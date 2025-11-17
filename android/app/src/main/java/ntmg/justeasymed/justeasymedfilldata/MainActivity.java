package ntmg.justeasymed.justeasymedfilldata;

import android.os.Bundle;
import com.google.android.gms.security.ProviderInstaller;
import io.flutter.embedding.android.FlutterActivity;

public class MainActivity extends FlutterActivity implements ProviderInstaller.ProviderInstallListener {
    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        ProviderInstaller.installIfNeededAsync(this, this);
    }

    @Override
    public void onProviderInstalled() {
        // SSL provider successfully installed
    }

    @Override
    public void onProviderInstallFailed(int errorCode, android.content.Intent recoveryIntent) {
        // Handle error
    }
}