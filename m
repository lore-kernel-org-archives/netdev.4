Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798385534;
	b=2a2j73twWuZC5V281Pma9o1u0/ZzS50XXXxU4TAHLQLx9vJGxTMqq3YdeYnN4LnqaXW7
	 NNddd4U6KMV5YvdYYZqMZJWAF8BdULCkg01KdyUg7+huVwtBoUkoLTD7ceotxJ0i2uSWZ
	 g4HstbxVFur0gVlakTTm/C2ZHFARXtmiZnW6/XIG//9CjFm+KjFoRLV+Fs0ZjtaWGmzTp
	 dnPDCEONRUHLctBHstbTAFQfyyPEuJ7CW7+zdUu0C2qSxnvmMTsT5gSQFhmUKfWXCSSLS
	 bkihFnyx++jlFG8QCV7yNGF8iLBbpbvkRSHzJuaOUc44dDEYaWgnd3LrYrT8TrU0Q9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798385534;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=waU+JKCxX4K6Ltgfp4pzbktvR0tBQBn9Mv3G4hrU3CE=;
	b=AK+lnrhd0lDKPwu5UPklf8SrmYaIaRb145Y/qRBOEWYojuVnAz3QQgBEtlXOGYvMf3TI
	 1NmBpZzCHnq0yM68W2faiv+tA3hLR9Tcgppg0FxUVjw8GVPURx+7kuqp9k0F//poNRBHx
	 0QGBXdbx+Vn7h27eo9S0tVeiE1PNDIhfz9JQodUP21a+DW5dAaYVl2P/mnglUyos5MhvO
	 NQeZJ+cRnbw+ruNp+sw77JOM7AYGedGymLA4sOsybc00Rtk2C+aW8WUVS2ckx6f/b0L0C
	 y++YnbevTpBg2EGy+RfyWD0ADhXDF01a2KsRJ7tWnrDFm0pFi118dlyiOvxAdPt4FRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XU9cVxyT;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B9CF606A31F
	for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 15:32:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B9CF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XU9cVxyT
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f59c999af7so32587955ad.2
        for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 07:32:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798385533; x=1798990333; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=waU+JKCxX4K6Ltgfp4pzbktvR0tBQBn9Mv3G4hrU3CE=;
        b=XU9cVxyTvS/NNB23BYrlSkbslDXPjU2jTJgdlIdSrOMEgGp77V0V5s3b63D6zHsWEe
         r6+N1PCIu+xYH2oCspx/eAqNeopIJ2nUURE3NORoRqXcD+vbfTueXDRY4tgvo16c9k5j
         JyJ6hUdrnZrnek6XuYU8zE8cNTTPmXhtEA48dY+dsYvGPxsEpqQP1IyVwOZQc3I9BAd8
         a+/1YfVJQRE6JsF5mzOJuZB7C36COiSg6LPqonRrT2H2BiXP/dUh7gejoLtSoGmeJAEO
         TXT6m88k/REGGaSinSqg7OJpnAwrlRP4/idUurWO8r5latxfbTDX+rI8OviDuOAJ7EL6
         8/bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798385533; x=1798990333;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=waU+JKCxX4K6Ltgfp4pzbktvR0tBQBn9Mv3G4hrU3CE=;
        b=oB0jWsJ08PLo0/D6CnU4L5NPqmGXfemjXRb2MG8m56NF1jciLH6se7Agc4w0bWa7m1
         H44LsXwXUAbFsESQZon6GFUigC8Xan3/fi+WGK3xlpedhb3qgxadHFPsvMg1MtwBo+En
         Z4x6UC0uWFVhNmz97aSOuxw3qiBi56jVSr5Z2YimhnEBxpept4u+/WgiSc9FbjjlG9dn
         ly99Tyx6n2jmH81SVkbCNAlPHaq1cuOixNJiNyStTfxgLxSCmCmQ6xG7NxnGUHzkXbP+
         Efj4J8GH5wAcllpPzsgXkqfymQFhYeDHbL57TCdwTFpPo5auHX3PsNP3tg2l8szfa5hD
         DOmQ==
X-Forwarded-Encrypted: i=1; AL+hErH/zSwkg9rKvBTczcSMAqnm8dq62D0hIMQ1ziIjzGKcQWGdTjjFEvEBkPIUNqMQo0IaP1ARSDM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHuvmUQmskp+BWBbth8gZhTkK9GWBQ//z9gCKz4Wou5e0x+HG60
	gQJHm6Kc9A1r1erYjCYygOEwE8TRctpkCiXduYOkZgSiqvrTC6M92AQR
X-Gm-Gg: AZFdTZfbKmjqA7A0kOmASECoN9nYpJ9w79UQ6I+3IwpzBPeJsPohWump6FO33i+lXtN
	vR6A6jaSXBmirN+vh+j9W0D/nw4P/1tE4I3/Gq7cqZmnzzoTgU71t6Dm89L3nI6yj4L0MmPG1M5
	u+SezJYFkqIQA99NLYRFT5gS2d3wYX4wNoxERElQubB/j5wlz5CVoDJDYPfHrleDKhZNaHRmhxg
	exjCDLzNMT+hbRUUx1WyOL42SMh55e1+lZKVCWXN/I7cNeoEajNU4rnmq87O5Ua4pyplVu7csw+
	NerVULBg3VC2Mp/uSGD1/CDfJmqrEinDa34iDK2o1npXnPR74SuVEtsH2LeoGhN8BlajAoAIBzx
	BDBWVmTlNudxOxhkvBaNParVCTkx/1Kfwe3WCKw+x6M1YOhegC0Ut/4+tTr7FDWfzr40948iTl+
	PH8h4iSjsUwR9hRHmZ7wpqmyRC0iiltiOsSwksjepns0dm/VG8AI/3fAUW8PP4/YSGBJghQhaZP
	+rn39PKQWcMtzeUbzZMDXD+C7g4AFsGM/AsHGTv876ibl0ptiUmSZQn/v1K9mI41LZuPGKnNNQa
	7UlueoEiOs2nDrxZQMXT4QV3J5stOYZJEzZP9hqpze331w==
X-Received: by 2002:a17:903:1c3:b0:2f7:6b86:183f with SMTP id d9443c01a7336-2f77232bb48mr158640945ad.39.1798385533346;
        Sun, 27 Dec 2026 07:32:13 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7779d1692sm108348875ad.24.2026.12.27.07.32.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 07:32:13 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: David Heidelberg <david@ixit.cz>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>,
	oe-linux-nfc@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] nfc: hci: validate response length and pipe in nfc_hci_create_pipe()
Date: Sun, 27 Dec 2026 22:32:05 +0700
Message-Id: <20261227153205.854622-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

nfc_hci_create_pipe() casts the ADM_CREATE_PIPE response skb->data to
struct hci_create_pipe_resp and reads resp->pipe without checking
skb->len or validating the returned pipe identifier:

- If the response payload is shorter than sizeof(*resp) (5 bytes),
  reading resp->pipe reads out of bounds.
- If resp->pipe >= NFC_HCI_MAX_PIPES (128), a value above
  NFC_HCI_INVALID_PIPE (0x80) bypasses the caller check in
  nfc_hci_connect_gate() and writes out of bounds to hdev->pipes[pipe];
  a value equal to NFC_HCI_INVALID_PIPE leaves *result as 0 so
  nfc_hci_connect_gate() returns success without creating a pipe.

Validate skb->len < sizeof(*resp) and pipe >= NFC_HCI_MAX_PIPES,
returning NFC_HCI_INVALID_PIPE with *result = -EPROTO on malformed
responses.

Found by code inspection; compile-tested with W=1 (not triggered at
runtime).

Fixes: 118278f20aa8 ("NFC: hci: Add pipes table to reference them with a tuple {gate, host}")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 net/nfc/hci/command.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/net/nfc/hci/command.c b/net/nfc/hci/command.c
index af6bacb3ba98..f784a00a16c1 100644
--- a/net/nfc/hci/command.c
+++ b/net/nfc/hci/command.c
@@ -225,10 +225,21 @@ static u8 nfc_hci_create_pipe(struct nfc_hci_dev *hdev, u8 dest_host,
 	if (*result < 0)
 		return NFC_HCI_INVALID_PIPE;
 
+	if (skb->len < sizeof(*resp)) {
+		kfree_skb(skb);
+		*result = -EPROTO;
+		return NFC_HCI_INVALID_PIPE;
+	}
+
 	resp = (struct hci_create_pipe_resp *)skb->data;
 	pipe = resp->pipe;
 	kfree_skb(skb);
 
+	if (pipe >= NFC_HCI_MAX_PIPES) {
+		*result = -EPROTO;
+		return NFC_HCI_INVALID_PIPE;
+	}
+
 	pr_debug("pipe created=%d\n", pipe);
 
 	return pipe;
-- 
2.25.1

