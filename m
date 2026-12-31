Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798727024;
	b=Vv/1wJK90mGcmhjnPu7A4S6Pe+zTAnfmoCg+KtkOfJ30LDhY7x7uIKGKtFKC/EiA7Eiz
	 rc7yFqUwg2TBbzcrvva9B3z/X23gdqw13wvLhmz2OocEFwUs1c5B6CkXQ1hACy25Vb30c
	 h1jFBJ9a0H5J5mP5AEkmGLl2zafsNlHxn4ef7m9j5jNYos1MGjy6u/ZFdAIa3cCBjas9d
	 xX7OUFIl550gFkY0cuFJCDTWZydt0vEXFtdpYcwmt37e59sIo2XjVx+8hyb6YdNHz1MbU
	 vv8Ll79YV5TBwig8Ga+Si+oraSKcLJhmb04QaUqEzavNmhEeXiCRl6eQcCfi5WT3ymw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798727024;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TZb79yJu+4AfRcfVv8clEQ01TYT3hTxltRwZNWQyfBY=;
	b=bLNLMihkOT1s5eeM58a6Eyg4g6O8IvO5zzBC9cEBP6u0H9mD+Oz0MMFKpo/AHkhr9Ltb
	 dVqRh1z7D3IG7c/s4EIR9JyXffQHoUw7uyELpZzRRAfhfWeMoPKa5sudhW+jYGns2EUfe
	 2z2vxYSfZBqmz2VH6hquVbs6NhSYq/ajZeGzY6B7p7Xeo6SkFu2Pssp/CpOpLpRNgCzZv
	 HzPchEbv0+E9tGG9VIs6htkyl1AS3Hr+qVA6O/jxUOvbnuEbk5fbHcZbrcoRbo/hOXsd3
	 eYCzqz/op4f3h6g1bOp6Tt7XxQIU/7+A5/1KXEsopAJaURnc5pKSafuB/Wr7RGf80+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="rgKhFgs/";
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 850E9606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 14:23:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 850E9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rgKhFgs/
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-38ada2def17so8024978eec.1
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 06:23:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798727024; x=1799331824; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TZb79yJu+4AfRcfVv8clEQ01TYT3hTxltRwZNWQyfBY=;
        b=rgKhFgs/fVjiOkou8f0UdrrU89tmE/aLBjqHLP+zNzW0R4EpmIj14IFNE1aeH7WpBB
         jv5MczEVEtoKspTaF97nxZ17ee4I/VBSV05PqdVei6JjQQ8YuQXAYf/lCQ/aQaweNA1o
         m3eA1ZAj5/bbd1dgUXppOC3sfrD3IcuO92MR4t+KwbQYOKyAykgLMHAiTkPgwiCyTk5p
         0tEEAoFa0GucTLfMzZFOwgJiJUapDel32V+rK4j/WhXmSVPOy1YtIp/u9Qb3l5m/2vja
         prlnTmg7w4LnKZ49ZlfTmkrgeUAoAXrcNVWWTRYJNjzF+VhjEWb8ASmnrDwd+zxhAHEO
         mi5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798727024; x=1799331824;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TZb79yJu+4AfRcfVv8clEQ01TYT3hTxltRwZNWQyfBY=;
        b=kX9c3YdpQVZ+85rydAssR2YoeSgxzPurS/Q8NGsthJV6AsWtGpzLD5RSgJCn0+S9hG
         UzYyslfoDpRh47O0nWmffC1nQVjcSr1w49me+TQexwiZ0cOj2UCqVaER8wglINcDYoc3
         Z97JU+XQ50VIFfo0PreTIsfSzg7do8tkDe0yg6a+uiguBFTqUIHq17XhDO4dmt0ugY5E
         3S8DnoUmAqpqzh5AxTVNt+5dDMs+76TGirFvKBM9g9dIuu47wWleSGLwSgkKB7EOoEIA
         w0eoPbsf3WVBRI/WfIreExHQfMulH3u7ivH3ejFTLLR+ir3QuwkdgjnlyURGnfdXOyrf
         B70g==
X-Forwarded-Encrypted: i=1; AL+hErEm4baY6drH/WJC8+g76690ERTvg0KvqSWQuXvyXof1LaPVlarA7EEzj4yakHN602t3LNLrVWo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFiLCJzaG0XCC/PubyKLcQUXxbt81q3UNLOm1HCvC0BoAdUZetr
	qS33uPRUNvMyz97InqLOW31LME7CLmHc9wzltGHQkhHOpBvfQeNlRAs=
X-Gm-Gg: AZFdTZeYu9cVvM3HoGpGBrGCxVeRYIcHxy5wxSmbJbXdgdSxyEs+0xiuL9y1qwJXtdf
	8MjL9QzCMooAZUJKuhrtHyMaP16MRuenY2uivEHvVaeETtz6qXIH4jjOat4yc2/qt5NNmmzNowH
	NttrxIEw04i6/c4gYvPi4HIrWbuEc7PoMtTVHHawibpDLQEekADsKWSIMKD+j5Gpy0DudzbmRwb
	Z8ycc6enNlWpmoAm8K5AkiFSDxjZ91WBbfQNCcxnHcPQAgkuiEiEWIxDQXwY8urKTET0Uk8emWm
	SO6+4uVz2eWnEFA6mkRmQFqftXEHwC2EmEZmzqNxHoZUR+ZAtGGNYMFIk6Q3LT0H561FfszxBF9
	vWdMdXnia6DQAzAVm9GiR9EMn0wUHGS9fR04RwQRJtzwH+NaTOvtphZIY21WKk+bS4v9Ea3L35/
	/2cz40uFdtBl35tiBcxY+tObT5b63RNrKcpAnbdXr9Khae0/tPxFXw4E0rbjU/gGSMvx866dBgR
	56DRYIAwHM0bfW+nbmo0N2DqSDjIq5pDSr8lBAvJUxcIY9T0WwWYMWfs7EnGN+glR/uYijxJPKb
	CcCqb+XzzPxsXsScyF5D6Au7jcwzJVEQoFYSVDUCnA==
X-Received: by 2002:a05:7301:9c87:b0:38a:bd7d:df06 with SMTP id 5a478bee46e88-38b2791031emr47952751eec.17.1798727023431;
        Thu, 31 Dec 2026 06:23:43 -0800 (PST)
Received: from localhost ([2a09:bac1:36c0:108::1c6:5])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm83263435eec.11.2026.12.31.06.23.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 06:23:43 -0800 (PST)
From: Murali Krishna <muralikrishna2444b@gmail.com>
To: elder@kernel.org
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	crimson1984@foxmail.com,
	netdev@vger.kernel.org,
	Murali Krishna <muralikrishna2444b@gmail.com>
Subject: [PATCH net v4 2/8] net: ipa: ignore BYE for nodes other than the modem's
Date: Thu, 31 Dec 2026 19:51:57 +0530
Message-ID: <20261231142242.67398-3-muralikrishna2444b@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261231142242.67398-1-muralikrishna2444b@gmail.com>
References: <20261231142242.67398-1-muralikrishna2444b@gmail.com>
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

When any QRTR node goes away, the name server sends a BYE carrying
that node's id to every local server (ctrl_cmd_bye()), and the QMI
helpers pass the id to the handle's bye callback. ipa_server_bye()
ignores the id and treats every BYE as the modem going away: it clears
modem_sq and the modem_ready, indication_requested and indication_sent
handshake flags, whichever node the BYE was for.

A BYE for another node is sent whenever another QRTR endpoint is
unregistered, for example when another remote processor stops or
crashes. While the modem is up, that resets the handshake state for a
modem that is still running; during the AP/modem QMI handshake it can
stall the handshake until the modem restarts, so the modem network
device is not created.

Once the modem's QMI service has been seen, modem_sq holds its node.
Ignore a BYE for any other node from then on, and fix the comment above
ipa_server_bye() that said it is only called for the modem. A BYE that
arrives before the modem's service has been seen is still handled as
before; a later patch in this series deals with that window.

This was found by an AI code review agent while reviewing a QRTR
selftest, and confirmed by reading the code. On a distribution 7.0
kernel, closing /dev/qrtr-tun after it has carried a frame from a test
node delivers a BYE for that node to an unrelated local QRTR server
socket. The IPA reset itself has not been triggered, and the fix is
build-tested only (arm64 with W=1): I have no IPA hardware.

Fixes: 530f9216a953 ("soc: qcom: ipa: AP/modem communications")
Signed-off-by: Murali Krishna <muralikrishna2444b@gmail.com>
---
 drivers/net/ipa/ipa_qmi.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ipa/ipa_qmi.c b/drivers/net/ipa/ipa_qmi.c
index e8c6e0cf9f7b9..545d518d5be11 100644
--- a/drivers/net/ipa/ipa_qmi.c
+++ b/drivers/net/ipa/ipa_qmi.c
@@ -185,7 +185,7 @@ static void ipa_qmi_ready(struct ipa_qmi *ipa_qmi)
 		dev_err(ipa->dev, "error %d starting modem\n", ret);
 }
 
-/* All QMI clients from the modem node are gone (modem shut down or crashed). */
+/* A QRTR node has gone away; the modem's, if it shut down or crashed. */
 static void ipa_server_bye(struct qmi_handle *qmi, unsigned int node)
 {
 	struct ipa_qmi *ipa_qmi;
@@ -194,6 +194,12 @@ static void ipa_server_bye(struct qmi_handle *qmi, unsigned int node)
 
 	mutex_lock(&ipa_qmi->mutex);
 
+	/* We get a BYE when any QRTR node goes away, not just the modem.
+	 * Once we know the modem's address, ignore the others.
+	 */
+	if (ipa_qmi->modem_sq.sq_family && node != ipa_qmi->modem_sq.sq_node)
+		goto out_unlock;
+
 	/* The modem client and server go away at the same time */
 	memset(&ipa_qmi->modem_sq, 0, sizeof(ipa_qmi->modem_sq));
 
@@ -203,6 +209,7 @@ static void ipa_server_bye(struct qmi_handle *qmi, unsigned int node)
 	ipa_qmi->indication_requested = false;
 	ipa_qmi->indication_sent = false;
 
+out_unlock:
 	mutex_unlock(&ipa_qmi->mutex);
 }
 
-- 
2.43.0

