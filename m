Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797352557;
	b=IobgGOV9w6dxD+OvYFnM9iATBdkX1ZFAI2bpGY6EADMIudm9A4IgLTetFjH3bXLT/m77
	 8D0L+yX3P/qSzujRGlS1jmuUY/XnqkPVbQRG1X3z8/7HCHg7hT+lCANAM6YXqZm2jb63k
	 cZBh/5ESA9GOW25CLBHBQ5IQjITMcMSWUSOEgYksbZFdeBqJLUq4/FxO/go2SITTDqWk5
	 6zzxQlK/gqsTUIcrMHVh4LHsPU8y45FFAwOsDUJO78Qk4vt0VcLCwv1YA0GMt+gsQz5bH
	 1ynthImQIPl5PR+QlHTxBE2xY4vD60VqfNUMn6WcVSfuCJRpMc9Dn2COvXXi945RoGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797352557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Q+VMgQhFLyzHAObGIyC/QUuoCD6SLvhQ6MGpaiehvwM=;
	b=Q4LNU+F13wVV8k9DTc2EMhhUew+TZ/aMLUMFz1LJo0UlMnymueUEJ2qBK/4aGIApB2yQ
	 QU2/gvWua9FGGgo9HkGx2AEcKKUh0N8QuSL15qSSvdgnmZtQM/km5d9hKz33q7uLqUw/P
	 NESq/jxfGh7K8LzzHFy8P+FoRkh9IqRiOx8H8/ScQiuMQ87xV+l1DacgdcqBd2RGnWZyt
	 aJ8kNMsEMvO9kqnixeeatqPfDHyxH9DcdaqPR//ke21d7U8FYyWhuMHZDSsQuvJvWAEcx
	 h56LUTeXRqE3HrULYbqebrwVRpQNwNP3p7dicHhkCEenbUQjDT4M9zjl6wWOx0aqGwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ikotaslabs.com;
	spf=pass smtp.mailfrom=ikotaslabs.com;
	dkim=pass header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=RqSvC7Ha;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 687AF606A31F
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 16:35:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 687AF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=RqSvC7Ha
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38a43c0b706so1377663eec.0
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 08:35:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ikotaslabs.com; s=google; t=1797352555; x=1797957355; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q+VMgQhFLyzHAObGIyC/QUuoCD6SLvhQ6MGpaiehvwM=;
        b=RqSvC7HaFGLJb/VaD6KEsOTHx0htFaM3mdL5vp0/fiKrQo0EgIwUGOPNy5Yv/9GjLc
         nNm/DpBCndleHJ5l/Zt2z6shmcMkLqE+IRKFxaNHVwqBJ6I1SgTktKu6WWwVZOjn8hGw
         mQsT2BM1Szg+wvsIJGb+6yUdzdDAzW8M1MoP5Pb1SOthkC3ouo1dQVZYdyv7/ENccJDf
         ATs7Ccx7w+hCs8uvWr+ZjoMe/pr/1Pm5e3tM5nfVgXspne6qND+5UuoFcY9/zyD1ec7P
         pxn6CPiEAyuGFtOiyBIpHcgsFYVqYivIxGlPq5dDkzkTburtE92821pVIiJFA2OaJbfI
         nDug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797352555; x=1797957355;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q+VMgQhFLyzHAObGIyC/QUuoCD6SLvhQ6MGpaiehvwM=;
        b=v4/R9bzjF8iZOxcJprUC+9r5tG2Icd2q+J7sbtcAnDWV/NH+YhXAyBXJvch270vTnG
         AEcoIW8zHIodXW9keNmv3OG0NdFMEjEUlCWzU725jUOzOR0R2q03sc5Pd7NfigM1yPJe
         n+DudI59FiOBRPrgOce03AVacWqd3mHG280X6h09KhG4seOIbBoCIYFaK8bugYIkrz1N
         7cSayJYbujgBMWmTLoQbN5IGA11ojMUGh2U+xGUDQwA9mTibSqgH/1YsLm8vN6dNDQLB
         5X/fAb5CuS0oibFMYiDZD5WQ7nKFaBJVAn7Nd73zcojd0ltOwpFvgkFPZark4FQkbiJN
         Mhcw==
X-Forwarded-Encrypted: i=1; AL+hErGEldWnbMhThMTJQQ1k5BZxneykZmIJXAUU/iqwf71LAuE/VZ0rTYlSRnqqqw/sXDj5cVeejAQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFFT79LePtGbJPUu1gbllbOFk+P7p6dByBh0DfcFUneDQ7lvGBt
	ntPRy2DKSXsFnyc//MvJBHS+now1i0TRp/g5RhgbCXm2L3tuWQ4p4WXF2olrTS1U94upbSP1Z3h
	kiMCFBPg9
X-Gm-Gg: AZFdTZe+GWLJCCJ6tdrr9Ayb3dSx+2FhVdi+bZ+CkECo4BlOlELUEtOB7mf7B273Nt8
	yqMjnYCvMu9xzoFbd5ETpk4L9CF4WUjxXHQybsCTbq0mmLkFo3X+DL0HItd+T7le0mUuyGgk5tj
	Uv24ugBv+DbHambW97iVQBDkqD/tcD6bwFHD2OMyPlQrrr1Mj/3lm+0pX0cJtbenQDk1hnKvNdk
	C0UkIiQiakAnK7mamnbBMUstMm/rjU637xuqliw93RpV4/DqN/SvowRfRm7gfdjBcLjGNkJSdja
	j3PH8dUCI/2OpMuz0wzEnvafFRbt1d0htpLP9captienuarL2B6RO2pfPSTQ/Snl5c82opVXHpr
	4XSmTekzIMOoRnjMjDA1Qc8OkypcMQbzt/uIBOiSCNF1wi79GjdcKevKO7cm359fMnpe2YXJwcE
	55FLR2h3FdW+mYCsPh0m6z5TYnEK26v3voSGzxl228gM7GQhEp2O9TPq0MIfFrhhlGakDHz54EQ
	KG0Q1/XSCT3q2nTIL803ZH3pQUtl3kRdGxpCj3BEw1lsB3MQzmQtjqBPciq4fKKJ97H45feLM5q
	ORBZCJzWSYpqqerJ+7fvtHlnZQyJtCysTVsqZ4xRVhxRoPCv2trXSbgyQ/oHpBmrUUvfnyxAHyG
	0VF1ADZz7djadNetM2ue9BwPHxDUAs9/ua71bprm29bWrfANkiex9iWCja4zpjxpnFuOM0IfNHU
	tq2uX3CJ5p3CTrwr6eszOeAf7EOjVmWN30dSp8Vqo=
X-Received: by 2002:a05:7300:a986:b0:376:13e5:e8fe with SMTP id 5a478bee46e88-389fc804f60mr11074703eec.3.1797352555112;
        Tue, 15 Dec 2026 08:35:55 -0800 (PST)
Received: from gx81.tail3ecf1.ts.net ([240b:11:99c0:1c00:9e6b:ff:fe84:e26e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419c9ee9sm5441096eec.7.2026.12.15.08.35.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:35:54 -0800 (PST)
From: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
To: marcelo.leitner@gmail.com,
	lucien.xin@gmail.com
Cc: linux-sctp@vger.kernel.org,
	netdev@vger.kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org
Subject: [PATCH net v2] sctp: preserve active associations on send errors
Date: Wed, 16 Dec 2026 01:35:47 +0900
Message-ID: <20261215163547.1009512-1-ryosuke@ikotaslabs.com>
X-Mailer: git-send-email 2.56.0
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

An addressed send can create an implicit association. While
sctp_wait_for_sndbuf() sleeps with the socket lock dropped, another
sender on the socket can find it via the peer transport, send data
and establish it. If the creating send times out, it still frees
that association. Holding a reference does not prevent this.

The return value alone cannot tell whether the association has
left CLOSED. Replace the -ESRCH exception in sctp_sendmsg() with
explicit checks. Only free the new association if it still belongs
to this socket, is alive and remains in CLOSED.

Once ASSOCIATE has started the handshake, even a lone send that
fails with -EFAULT can now leave the association alive.

Codex helped identify the race and test the fix. An unprivileged
loopback test filled the send buffer on a one-to-many socket, then
allowed just enough space for a second, smaller send to succeed.
No kernel modifications or fault injection were needed to reproduce
the race. The established association survived the first send's
timeout in all six runs with the fix and none of six without it.
The IPv4 and IPv6 SCTP VRF selftests passed on x86-64 with KASAN
and lockdep enabled.

Fixes: 4f0087812648 ("sctp: apply rhashtable api to send/recv path")
Suggested-by: Xin Long <lucien.xin@gmail.com>
Cc: stable@vger.kernel.org
Signed-off-by: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
---
v2:
  - Limit the change to sctp_sendmsg() as suggested by Xin Long.
    Drop the extra association tracking and leave the error paths
    in sctp_sendmsg_to_asoc() and sctp_wait_for_sndbuf() unchanged.
  - Two sends waiting for buffer space while the association is
    still CLOSED remain outside the scope of this fix.

v1: https://lore.kernel.org/netdev/20261207195516.1108605-1-ryosuke@ikotaslabs.com/

Codex applied Xin's proposed condition and ran the tests. Codex,
Claude and Gemini assisted with the commit message.

 net/sctp/socket.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/sctp/socket.c b/net/sctp/socket.c
index e97eb78e2..57e66edad 100644
--- a/net/sctp/socket.c
+++ b/net/sctp/socket.c
@@ -2093,7 +2093,8 @@ static int sctp_sendmsg(struct sock *sk, struct msghdr *msg, size_t msg_len)
 	/* Send msg to the asoc */
 	err = sctp_sendmsg_to_asoc(asoc, msg, msg_len, transport, sinfo);
 	if (new) {
-		if (err < 0 && err != -ESRCH && asoc->base.sk == sk)
+		if (err < 0 && asoc->base.sk == sk && !asoc->base.dead &&
+		    sctp_state(asoc, CLOSED))
 			sctp_association_free(asoc);
 		sctp_association_put(asoc);
 	}
