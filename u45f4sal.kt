package com.example.toastactivity

import android.app.Activity
import android.os.Bundle
import android.widget.Toast

class ToastActivity : Activity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        
        // Display a toast message
        Toast.makeText(this, "Hello from Toast Activity!", Toast.LENGTH_LONG).show()
        
        // Finish the activity since we're just showing a toast
        finish()
    }
}