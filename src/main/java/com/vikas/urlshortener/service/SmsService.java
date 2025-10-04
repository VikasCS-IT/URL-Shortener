package com.vikas.urlshortener.service;

import org.springframework.stereotype.Service;

import com.twilio.Twilio;
import com.twilio.rest.api.v2010.account.Message;
import com.twilio.type.PhoneNumber;

@Service
public class SmsService {
	private final String ACCOUNT_SID = "<TWILIO_ACCOUNT_SID>";
    private final String AUTH_TOKEN = "<TWILIO_AUTH_TOKEN>";
    private final String FROM_PHONE = "+1234567890"; // your Twilio number

    public SmsService() {
        Twilio.init(ACCOUNT_SID, AUTH_TOKEN);
    }

    public void sendSms(String to, String messageBody) {
        if (to == null || to.isEmpty()) return;
        Message.creator(new PhoneNumber(to), new PhoneNumber(FROM_PHONE), messageBody).create();
    }
}
