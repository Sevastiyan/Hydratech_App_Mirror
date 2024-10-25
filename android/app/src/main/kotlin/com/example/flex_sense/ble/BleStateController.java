package com.example.flex_sense.ble;

import android.annotation.SuppressLint;
import android.bluetooth.BluetoothAdapter;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.util.Log;


public class BleStateController {
    //TAG
    private final String TAG = this.getClass().getName();

    private static BleStateController mBleController = null;
    private BluetoothAdapter mBtAdapter;
    private BluetoothStateListener mListener;


    private BleStateController(Context context) {
        try {
            mBtAdapter = BluetoothAdapter.getDefaultAdapter();

            // Register for broadcasts when a device is discovered.
            IntentFilter BTIntent = new IntentFilter(BluetoothAdapter.ACTION_STATE_CHANGED);
            BroadcastReceiver mReceiver = new BroadcastReceiver() {
                public void onReceive(Context context, Intent intent) {
                    String action = intent.getAction();
                    if (action.equals(BluetoothAdapter.ACTION_STATE_CHANGED)) {
                        final int state = intent.getIntExtra(BluetoothAdapter.EXTRA_STATE, BluetoothAdapter.ERROR);
                        if (mListener == null) return;


                        switch (state) {
                            case BluetoothAdapter.STATE_OFF:
                                Log.e(TAG, "bluetooth state change: " + BluetoothAdapter.STATE_OFF);
                                mListener.onBluetoothOff();
                                break;
                            case BluetoothAdapter.STATE_ON:
                                Log.e(TAG, "bluetooth state change: " + BluetoothAdapter.STATE_ON);
                                mListener.onBluetoothOn();
                                break;
                        }
                    }
                }
            };
            context.registerReceiver(mReceiver, BTIntent);
        }catch (Exception ex) {
            ex.printStackTrace();
        }

    }

    public static BleStateController getDefaultBleController(Context context) {
        if (mBleController == null) {
            mBleController = new BleStateController(context);
        }
        return mBleController;
    }

    public void setListener(BluetoothStateListener listener) {
        this.mListener = listener;
    }

    public boolean isBluetoothEnabled() {
        if (mBtAdapter == null) {
            return false;
        }
        return mBtAdapter.isEnabled();
    }

    @SuppressLint("MissingPermission")
    public void enableBtAdapter() {
        if (!mBtAdapter.isEnabled()) {
            mBtAdapter.enable();
        }
    }

    public interface BluetoothStateListener {

        void onBluetoothOn();

        void onBluetoothOff();
    }
}