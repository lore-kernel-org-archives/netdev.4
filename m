Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797203141;
	b=oFebw1q3DdyE9WE9MDtPL+XoyeRs1D8fRtbsKiIYqnM9ScfaBTZW5C4d6aM4ZTptkyFX
	 HZ2oQyq2lwMnBvQus0GlPuv0PaJzYcxAZKUBwKbjDTQWbj822nNUC408az19EppJqsWsO
	 gmekMQS3NCNOhNtmOEZ5rDpdIht0QH/cgrPj5C564GCUHnybOzrShl3mv3tWfpblHdTcj
	 GhHNvzn3DEpr5Lptpl7Lbh7Q3W0kva39XjsUNcZ2QDK9txrk32wUDitEi5ePbr/RFomKq
	 lk12nTNqZnS1jptKKnRSiPsVREsLPEKrRd3gy2JwqzPRIpG1YfVzmPXV8XNOtjswbqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797203141;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4hnVm6+OP6AEKOpjISR83VEMuQPnDIi5SdXJEJbaveY=;
	b=lrilGyHq1cu6EKag0Ed6Xp+pohcagsywlVnBEo7kuxrScPZGA0X3gVMPJqJF7AghBipn
	 laOZG52zmm39FQ3Brv73N7SPt0vEW12BpP0TggGcrwzoo4GWpI9e5QOjNR4efCnW92iBn
	 tpfYpzyr3rZTloFEO15Mpuig0g5xwP+9aXptNTWoXpucwTsNMOUJIgLl/hARMjTgvcveg
	 LLRu8lXbu/i4AUJm3u+PncfMukH8tfxJnaFdj0nm9s815OyeX0nzEQtxDMqL2aQ9kpNv0
	 4jjLZl2mCCaPbDBhhmx/47JkvT4nb3r3SnJlTXG5I5CPRY2YhnWyyrvpI7vdKypoqbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rWXfLmmL;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8E2F606A6A0
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 23:05:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8E2F606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rWXfLmmL
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1a2af4c8d00so4923661c88.0
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 15:05:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797203140; x=1797807940; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4hnVm6+OP6AEKOpjISR83VEMuQPnDIi5SdXJEJbaveY=;
        b=rWXfLmmLvoIXZizBHWfpEbFLs6J/EEl0lqwYgf90z6JPII6eSVUCJG98E3asbZ0MAq
         XOqCQbzIxcJG2eJ+NWjDmCBf+cqNlr+wEPw9008x5U20jPMT1AixLsRtKtvw9uxluE0A
         xx1Ac0xPOslFHn7NdUKRrfN3N1yrqpEKwEED+ADmNNt5Y/ZLBN+DVYhSgcrBBYxUS9na
         YHr6VE60uWYgcrHi3XUEUvsseukdixy3dx53WsiQp2V66ZjXtdLNX7//xhqDk52LZYul
         S6TePABT4rPOayKVPd/LrriFxdVN4cRUj6ioZecEoKwCFgzWg7+OiN8VOpLDAVd25FGj
         y3Gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797203140; x=1797807940;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4hnVm6+OP6AEKOpjISR83VEMuQPnDIi5SdXJEJbaveY=;
        b=sZwlpMM9DvofnHwYISGwDCYIzs907CEof/epmQRRxbk5fouJB4p3/O+fcgbTX+NaGw
         1ix7o4AUS3F/jRPhDbQ1tv4463RHQ6ztGlWT+WFhG4OOKSMV2pUZWaDWDr+JqJksXmlY
         Soo3WqHtZ9OKlkjpllAUKXxRENRqDfMPfUvcWv0HMOO6NqJlbP1FULKNyObMfnjJ95Qn
         K8wOMGTa9XmaXYQjFOuqEqgbEEZ+0SiQDzTEVAR2RSrch6tXExgbmhebqxceNTc8DeY4
         0sof3w6ztDkc9xeLEfLY/deV6Gm6b+H+ief9G9+9QQEimGy1yqVdh3XNX9rI89RAcwp3
         qxkg==
X-Gm-Message-State: APuU4Z94ABAYNy6aGgnA0K8boB0TDtske681PUz45JPqRZJ9uGq5oq3V
	6z4tjyh7CcZLSK5sjJ1a5+RlCMFk/UsWWZouuR41IRJwrNqtWg9xXPISS9YL/A==
X-Gm-Gg: AZFdTZeu6jFaMirWYmMnUsDg2a2ksX7+8wdWyN5nXcO6QRLkHHmE/tyAe91+Mwzavua
	q0IQFCzvtPxKpAlNd1XPt48lwwPoFvl7qBoOcMc89awRJQWVM9hP/OhzUBjnEtkE98eYq0ahoCW
	eS6rEbKI+g8oCtjrcYt3KgQXocSUrh+YIxhcnuZR3xOi/rz9dOGeIjI/YcrcLNeAkZmAhVK290z
	puC/W7Q6Sve77WHSVgyMdgluVnuy21teo1K/VHGCBgNB5MQNgzv1oglnOK7VexvFAGKCodcA1+h
	IyR7gC5nNdIELXyj3yx/4BCQ2/PwvJxC816P62zQjl3N4Ajpey7V1TTge/KxDHaH5QZcSUTkrG5
	zE82v7bS+sQ2K/eb2hyEKRrqeJ0EUpM/8bvmE9vqcEewZ9Wb98O1o+Jw5Vls6lnjtJWY9igdrtF
	HHVtzlSJXAH4sCmQwiRgdLpbeXUN1uEubtLYKB29tHhAJFNzau1RYJHljAEVPRR+h4c2YxXKBLK
	rStKW2iUc6era009S3j+gGDBWkXtV7tmQ54zMndH+peB+fU5u2PbMgyAbSadenct/MeiJbf4AhK
	1WwZdpfW2FMiGA2sg0mFAATt+v64YYhzE1x+KLQxe3QnD0YiW/brwu+zXhmu4WM7ezNFWZKEDUC
	7MF+0biLBBpPbhbJ7FGF0T4HVsDL7X/xuHno7pgMomB/neQ==
X-Received: by 2002:a05:701a:cbe2:10b0:1b5:9b36:eb04 with SMTP id a92af1059eb24-1b62536dae4mr3267503c88.41.1797203139861;
        Sun, 13 Dec 2026 15:05:39 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:f1fd:eb00:2fcf:8370])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622149410sm17902188c88.10.2026.12.13.15.05.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 15:05:39 -0800 (PST)
From: Dave Seddon <dave.seddon.ca@gmail.com>
To: netdev@vger.kernel.org
Cc: David Ahern <dsahern@kernel.org>,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH iproute2-next 14/15] ip: l2tp: refuse a session_id with del tunnel
Date: Sun, 13 Dec 2026 15:05:28 -0800
Message-ID: <20261213230529.2107201-15-dave.seddon.ca@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261213230529.2107201-1-dave.seddon.ca@gmail.com>
References: <20261213230529.2107201-1-dave.seddon.ca@gmail.com>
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

do_del() deletes a session whenever a session_id is given, also after
"del tunnel":

  # ip l2tp del tunnel tunnel_id 1 session_id 2

deletes session 2, keeps the tunnel and exits 0. Choose by the "tunnel"
or "session" word, and refuse a session_id with "del tunnel".

Signed-off-by: Dave Seddon <dave.seddon.ca@gmail.com>
---
This changes a command that works today: a script that deletes a
session with "del tunnel ... session_id N" now gets an error and has to
say "del session". I chose to refuse it and not to delete the tunnel,
so that an old script cannot remove more than it did before.

"del tunnel session ..." with both words still deletes the session,
and "session_id 0" is still the same as no session_id.

With the add_del.t rows for this, to follow in a testsuite series,
3 fail before and pass after.

 ip/ipl2tp.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/ip/ipl2tp.c b/ip/ipl2tp.c
index 9f5222c9..8ec7882d 100644
--- a/ip/ipl2tp.c
+++ b/ip/ipl2tp.c
@@ -802,12 +802,16 @@ static int do_del(int argc, char **argv)
 	if ((p.session) && (p.session_id == 0))
 		missarg("session_id");
 
-	if (p.session_id)
+	if (p.session)
 		return delete_session(&p);
-	else
-		return delete_tunnel(&p);
 
-	return -1;
+	if (p.session_id) {
+		fprintf(stderr,
+			"Error: \"del tunnel\" does not take a session_id\n");
+		return -1;
+	}
+
+	return delete_tunnel(&p);
 }
 
 static int do_show(int argc, char **argv)
-- 
2.56.0

