Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797365164;
	b=00eylU5iZMvszz5C+Drn61WIHBTwd4zdObrBNCCjHKFuJg3o1cWKp7hTMndrHUHgsyNr
	 mvDCcd9d3DCUxfKcWv5yCHt8g9TzEDaVbbKzNt+teV4a8+2VhHNHpqSr5H1k4K7zRtWz3
	 6U8zHKFbo2r3O0lool3p82ubJPOJbnBzoFEbF4keeCDIReJBJ99r9bd1wnP/fzOtTo0Mw
	 leMQg3SG6CQf/WV9Z9FLGcnGB/xahQcr+Q/MFYeiLiZynYAe4CrWrVhw4abCGrR2DBwwi
	 ork3R9HNqczM6Fy2pUjrkvWV3oO0XmvcXNUFRAGNytes7nIWXmOPJs+MgtPUjEWy+4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365164;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jddhQdVgTDT2xo7vNgVR66z3pCIK3Tvd/NHHTy6KfxY=;
	b=lfJ1SbnYzLfcWy/37fmurvYLsEdVNeli78goJx7mpMLIGQc0Ll4ZquFcjPk5tAs7w2zH
	 H2ibU3oGyodpXc/+Srr41Jdsbo1g16RGpMd4P/rKniuNrNIzeldpcSrLOBpsfCkbEdhaz
	 MxccbDLCtLDRHYwY9kW2tL9mpMrmGmCsmAGWE55HLXnxTrI6S9BnRYz4rEk6/vSYVh64A
	 tShUFk/m58XNtHcHo+v9vEWe0IH1Boc8IGIpLA1S1Yo31JiwNJg/NEfgA8qQlERf5APkR
	 D/KjKQEgCo0Q7gTcVvUG6fWeDviOP8r7JxtatfXSuszlbyoE0u+ZpgKT4V6LrJRromw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KQMsf60l;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC7AB606A326
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 20:06:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC7AB606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KQMsf60l
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38a3a7cb097so2210621eec.0
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 12:06:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797365163; x=1797969963; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jddhQdVgTDT2xo7vNgVR66z3pCIK3Tvd/NHHTy6KfxY=;
        b=KQMsf60lb9aJ0epatpvAuwENrSYH0fNZfRdzxm1GgX9XkN6LkpposGVfJKZ0nGvtd7
         /Gmv8OEq6oivYWt98tXkOimrXxaPnRbfEzoB7ZmVsZ6wlT9iBH9ClDOnx3ZO97oEWE0t
         +kqCCEmiCfVUuvPRvhosihl3gmNfkVi+4GQdTZ5QSKw7ICeYXHNunOWDvhjt4RLSjqOg
         rRV/f5pmEfUI0bmWdHwRbZCxMlT/JUewS/rHpPqfr56718HcqG9Vz24ieYfet3YWjaIR
         +dbq8sEuZndlFbqHXP2CNkP6noWoizhQdHTJPSFTe+VvAeTTaXI03En2lOxbkg20Lalk
         IPdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797365163; x=1797969963;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jddhQdVgTDT2xo7vNgVR66z3pCIK3Tvd/NHHTy6KfxY=;
        b=PnBQ3Po5HHjJdyy2Vq5S0laUu3Or+DzEGxiMzPZ/wRgCNH48Xc6UByQGKvYw3tN80j
         cksY8M48wKt3XWrOaazvxVJR5MZf+KisBDOSuCm7wXNr5J/Ivq+eiPK91Td2fdMuk1Kt
         g6Jccxf8cUN72XFVMehCrJzNnjR/1uOyatiscLpOyFrKYO8BPAfW64eAxx90yy4aJMd5
         TgVD1FPtqwwz6AB+hw22vDQlQ8ShBK48xKvK2ykbNfF/qiE6Yu0hchh0sgCFeA62WJnM
         MzfceBHKhSjvFboVj6TjeK+P41/N7sSRGvR8ADC+aoZQgvT5g+bU9mJXOhw7ErubT06z
         uNKw==
X-Gm-Message-State: AB4q+uEaDH22GSJbvoyPWIRLk8uMh/ctMJVsEGlCt/2yBBU/qMFNX+34
	3nOLhJVuv2Q5xas2PgpWs5hiGjj6rFXtdOliZoEaIISprpAO25en/xQZhGh25g==
X-Gm-Gg: AZFdTZfBQt6L/zqXgXuja8yQ+mlJ/ul+sARiH7mK8q64bkPIje8sXheUnWd9rq2MxeE
	B9ERGjoHuBeJeyWGexJfc09ybBFUtqp4UrnppKRRlGUIp+bQakC5mokpfkcUdysVpybqGdKDiPT
	82bCQGdCHkuU0dxyb7fFVtE1YcnDTqaWXbJWKVlAI/teVhLmmTPTXKaKDJOeH9Zw0Pz/ycof1oY
	iWGI7knHLWWd8HH4Mk4Z6Wg4T5New0vZmJUy+NI1aN0Dm5lc6oxo9fzsMZyl6O+YH3Z0KRiUsMF
	ok5FFlRQsFkudjl5mYWriDYPdCE8/qk9HO7hAxoUm0D//nmFEvmcXnLbv4GOIOGlKg6KoUMX2dv
	JLR2y7sy3Nn6ZCqoDkrgMV9xxH5thT1KokyySc5LxAqVUkeU7CO5tjn1gmRGVjtLeEFBhQgFy2i
	KZqLcAk7wB4ZTentW3SbqV4iQyxHOTjn8ynpTthC/RDYyMAHOwNKFoBX/ymcUMVeFcpufm1Uvia
	k+en2kpzD8GUfrTgSEBs2NHB8WoCUqxC11HJJRC0HkQZJ4IJwgrNhnevfgqQVbgbkzR7zX6bNbo
	H1BQQ/6p8222B2QjaBdZ8SmaVIHcfM6l5KmUbF8GR7wEl1suQNxQZtAVDDC5bwRhhxo9aozT5Uy
	t0yjtcgmHQI4mCWLNinP91KcBRtYg8MjCE1DzEQQVcaGrmg==
X-Received: by 2002:a05:7300:8cac:b0:386:ab5a:d3f6 with SMTP id 5a478bee46e88-38a543cc6cemr500384eec.19.1797365162720;
        Tue, 15 Dec 2026 12:06:02 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:2222:bbe6:49b5:495e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a51211590sm1643921eec.19.2026.12.15.12.06.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:06:02 -0800 (PST)
From: Dave Seddon <dave.seddon.ca@gmail.com>
To: netdev@vger.kernel.org
Cc: David Ahern <dsahern@kernel.org>,
	Stephen Hemminger <stephen@networkplumber.org>,
	Jamal Hadi Salim <jhs@mojatatu.com>
Subject: [PATCH iproute2 4/9] tc: actions: stop after a failed get or delete
Date: Tue, 15 Dec 2026 12:05:53 -0800
Message-ID: <20261215200559.1930298-5-dave.seddon.ca@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261215200559.1930298-1-dave.seddon.ca@gmail.com>
References: <20261215200559.1930298-1-dave.seddon.ca@gmail.com>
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

A get or delete of an action that fails prints a second, wrong error:

  # tc actions get action gact index 99
  Error: TC action with specified index not found.
  We have an error talking to the kernel
  Command "action" is unknown, try "tc actions help".

tc_action_gd() returns 1 when the request fails, and do_action() only
stops on a negative value, so it goes round again and reads "action" as
a command. Return -1, as tc_action_modify() does. The "Dump terminated"
path in the same function returns 1 too; change it the same way.

The exit status is 255 before and after.

Signed-off-by: Dave Seddon <dave.seddon.ca@gmail.com>
---
With action_errors.t, to follow in a testsuite series, the 7 rows for
this fail before and pass after. A get that succeeds prints the same
as before. In a batch the extra line is gone too, and the lines after
it run as before with -force.

 tc/m_action.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/tc/m_action.c b/tc/m_action.c
index ee6d2aac..0372b4e0 100644
--- a/tc/m_action.c
+++ b/tc/m_action.c
@@ -696,7 +696,7 @@ static int tc_action_gd(int cmd, unsigned int flags,
 
 	if (ret < 0) {
 		fprintf(stderr, "We have an error talking to the kernel\n");
-		return 1;
+		return -1;
 	}
 
 	if (cmd == RTM_GETACTION) {
@@ -706,7 +706,7 @@ static int tc_action_gd(int cmd, unsigned int flags,
 			fprintf(stderr, "Dump terminated\n");
 			free(ans);
 			delete_json_obj();
-			return 1;
+			return -1;
 		}
 		delete_json_obj();
 	}
-- 
2.56.0

