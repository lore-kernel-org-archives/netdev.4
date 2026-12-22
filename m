Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797935293;
	b=Rd05UtYsUnIe8RoA9rhoYbGPbKNvgXo0qpjLk3l/fjzVoR4xoyutDUaL0Wf7B5tzVLeY
	 PHYih9JRvCaE36DvFyLInc33Dn12XWn+zytZpd0/dZE/NlAMEvtNe5E/2oXskAuJPEtLa
	 n/Kfdp9ozqT+kBpj+745JyKAmuyicSlf31NwCoXLDDv9ANfb/93ehY2D38e/nNVrokola
	 qlhRxHCaBbjACIJWg/6uMiTG4Mt/MgxKdXsZVlmzuslqW+nfGrmqYo61uVjzniel8oHM4
	 3iZIKVfTDrqSpEraFd0ZvwBZfT5h+G9a6EypuS97w2SinVQzm78L3q4EBuOALDWYmwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797935293;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ePJ9X9ClcHgZA7kbVdpI9IYArjIvaAprSuzz2MmxDHk=;
	b=fenZUKVlVnOYughINuPNBtVVv+DJDuTI+s5D2F2VQB+bPHcsBKEoh/zJEQOiBlrLeLEs
	 fP+F59rj4J02WHusgrUx6hMZYcy7fX6UbcO1wapLn/tnvv6CSeDJZfLOmMPxrmQHP7kzd
	 tWBs8qaRzWzO20C3BiZ5VDa1z6WwDjAz1QnlQpnMKH/TseDiFyCC/QBYIqZ9l5ZtS2Iyv
	 JsvucblfX2NhU7vHf4KdZOLV9OaJceouL+prVngt7SoBt/PBCQY8dld6EegWou+ZJRFH7
	 q4aopy5LfZfuf/ctqZ+hOuRVNm7JvHTcUeJzEjOHw736AcaW0+/sK9Wi2B7/pGBfcHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UTO1phQI;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F947606A334
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 10:28:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F947606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UTO1phQI
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ef4e8f1678so70739f8f.0
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 02:28:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797935291; x=1798540091; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ePJ9X9ClcHgZA7kbVdpI9IYArjIvaAprSuzz2MmxDHk=;
        b=UTO1phQIOGrx5MK/KvdhQnTQRAjpJjj72icKwjCl/8uSCXKxUf9bGq5Fzaw+OMFqNF
         Mp5P6wcQFDWCWOzj3i+f3uG0xmQKhcVx39f4uYWf4/D4bc4bKjCTcb9OeDqxD1nbwmhl
         /ckygrve1caI5HMIbKXxCqzEBFGGVYygmfVTliiCdocA3augK1RKghe9IXa94PauVieD
         wh9+GWrcwjSySaKpCtoOFZFFogu+r/PCCxIMQ+k6b0JDURPS/ioGXg3TTDFetkp+qUR0
         1YbsMyUeFnVzypHnQC/0ZtQAG88xYeuJG7jKAd5OcVw0+fQq6AJpNtxnBpDrBFfOWLWW
         H2GQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797935291; x=1798540091;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ePJ9X9ClcHgZA7kbVdpI9IYArjIvaAprSuzz2MmxDHk=;
        b=KSBBkTPEJ6Xbmrl3eCwxXDJbXr2yCMwt7HWoEktKaJOCmrBP+KzyWL8lnyKa4+4uDE
         MgqdlMQWCLLVbc90fBNvgHIM6eISgv0y5lKDYYY4DIge+yCKfdk9ZuOhNFwcDyj+4Atg
         vCImKq5Iy191ZSUIcW0fNknBFV1RE3QSIcej9IiubSTxa01Yvzm9Xpn0XOa8sjPRbW2r
         GepDhZxgfKTQS7E4Ia0eNvT38m9PZMTugtxLzjIsU6IniRLYOXG1bM+BRL49kH3ScwQI
         QelZHop+wxQAAA4x0Uxh41v4n/DtUQIraQNCx1LIOOwJ5EJclfDlF5Uqy5w0y6Mk0ofn
         Bwyw==
X-Forwarded-Encrypted: i=1; AL+hErHdVIB8RGLfcuB0tKsVs9cATKTlCfDqAwpmb4sJHQuYTCWFFipUXCBM5D3z2TkTqYVbKDyFABY=@vger.kernel.org
X-Gm-Message-State: AB4q+uElC7KpZN7uDcAHnvkIHU8gTMbyu4UwrmBX5IBvDoqb8X8ITI48
	+0vJqWaW8rVTj4yfz7Pdld9FoEmMkheemh6OIU0v2hbN4iF9yMD54EUE
X-Gm-Gg: AZFdTZd4mYDxPCEtS4lX8d7jyTpsoL68SNU07rRXvN2VfEBYgpRp/VI3BvZroD7x7AG
	qEdkBY7A9s70/qbsuBfYYinZGjTqARPgXCu2amCdkc1Zr03FvTnGGV8nOCaJnS66r0CSqLZUOTj
	sl1a/9krqqPa2t9LmoVdbGeFIDZtxoDU/P9IYDu9P0Guxx8jbL84EHnjpTQ0PotFnRSYQgL6uRx
	mDeiHUP2nKPOLmOW3jYzNNULziF7386MTiZHARaxpv7qJedFLwY1aCzlkCbARpeYcNxHVkWn3/l
	ol33RVIiQojU9HwPqU9ddsgvkxzWvFGWpsNoUdW28KyTw30sJgYpReBzgeVHsQQVtmzq4zh2EyZ
	evHPQmB8uxrXerjM2kt+2udQZnCDH1DyZRLefA4Z1Q22mvd62+35b+2GmJqdLAAYQ7/YRjONhp2
	f0AQKukUWjoU0PNVuqPnJpOyz28Hd5xRB7dEt/uOWYonjcreCZffD/bIZdyslhyJnY8h4Tpj8na
	KkYc0EA1XfM9ixn9//4balB2k/MuaJMAt3C/CHgjVHuvE1FScaaLAyiV4tnZcKBEVhNqEAtiZ20
	7ZvHF2i+jJi9pBpKleth+tN9XgszbCoDjhUyESxyDNiNxXj894UBNAh/u+HLwtUfuEXRFM3vPak
	EDK64MD70QckX
X-Received: by 2002:a05:6000:98f:b0:4ef:e29:397a with SMTP id ffacd0b85a97d-4effb76bb9cmr2856294f8f.1.1797935291187;
        Tue, 22 Dec 2026 02:28:11 -0800 (PST)
Received: from localhost.localdomain ([193.255.169.14])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef510accc5sm23036276f8f.59.2026.12.22.02.28.09
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 02:28:10 -0800 (PST)
From: =?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
To: Dmitry Antipov <dmantipov@yandex.ru>
Cc: David Heidelberg <david@ixit.cz>,
	Jinning Zhang <25031212117@stu.xidian.edu.cn>,
	Bin Yu <byu@xidian.edu.cn>,
	Haoli Zhang <26031212468@stu.xidian.edu.cn>,
	oe-linux-nfc@lists.linux.dev,
	lvc-project@linuxtesting.org,
	linux-usb@vger.kernel.org,
	netdev@vger.kernel.org,
	syzbot+6ff33f5523299c56d363@syzkaller.appspotmail.com
Subject: Re: [RESEND PATCH v2] nfc: nfcmrvl: fix skb leak in nfcmrvl_usb_nci_send()
Date: Tue, 22 Dec 2026 13:28:06 +0300
Message-ID: <20261222102806.95399-1-ahmetbilalyazicioglu@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261221135756.427301-1-dmantipov@yandex.ru>
References: <20261221135756.427301-1-dmantipov@yandex.ru>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Dmitry,

Both issues have already been addressed by the following commits in
net-next:

bf93be237fda ("nfc: nfcmrvl: free skb on nfcmrvl_usb_nci_send() errors")
301cd3d24c24 ("nfc: nfcmrvl: drop tx_in_flight when URB submission fails")

Your patch therefore no longer applies on top of net-next.

Could you check whether these commits also fix the issue reported
by syzbot using its reproducer?

Thanks,
Bilal
