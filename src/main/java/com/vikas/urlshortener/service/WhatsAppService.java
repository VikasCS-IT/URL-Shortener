package com.vikas.urlshortener.service;

import org.springframework.stereotype.Service;

import com.twilio.Twilio;
import com.twilio.rest.api.v2010.account.Message;
import com.twilio.type.PhoneNumber;

@Service
public class WhatsAppService {
	private final String ACCOUNT_SID = "<TWILIO_ACCOUNT_SID>";
    private final String AUTH_TOKEN = "<TWILIO_AUTH_TOKEN>";
    private final String FROM_WHATSAPP = "whatsapp:<TWILIO_WHATSAPP_NUMBER>";

    public WhatsAppService() {
        Twilio.init(ACCOUNT_SID, AUTH_TOKEN);
    }

    public void sendWhatsAppMessage(String to, String messageBody) {
        if (to == null || to.isEmpty()) return;
        Message.creator(
            new PhoneNumber("whatsapp:" + to),
            new PhoneNumber(FROM_WHATSAPP),
            messageBody
        ).create();
    }
}
