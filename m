Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797203134;
	b=K/wefusD+xCRURpjlH1tFWgo6QdUEXXLOef0JW0A3Y0bnwe8lbXJNCtfMbCJhaVN/7Xc
	 qWd97vFOKi8xUXxsk7PkUj7wZ6eePGKXir02LAuhYYABe0d07PcwdYW6tOuG70i7lB7RZ
	 ol7VMMfe1SK5HeqEXYe1v3GkFq+Ld7iAht9qdRiPQbnnPFwKUp6PPNUKC7xHMzHJrSef/
	 rEGUzAjqPlPNy9CEqIOp0zlYhcfjMXGW/06k4ly7NtKCm7V1DrddAoy3kQUIo8nlr8Jrl
	 XejMWYsyzoijJQPcwTg5Y2D6k9xboRe4tBZlQrSjJKwui6GdrAtgWyULKrlL1riCwIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797203134;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CaQXWOfhbWUnb7FE5hHk6TA760973dKb320hUMDYqnA=;
	b=VzCALMBnIFILOC6g5XeAR9cU7ij6GGwGttrymooFKDC0yG58FOWZMeIPPMorc5it9Vq0
	 /wHuWfUFbsOylWOV2SaVc3srRZoqSi/HgEyJvaHoPc3veJg8hZ9iP7iNJo0t49L7UASem
	 V2JNKoWdZNW6q7uz1aXY6u1J4hbBryf7fkouwwHZzfHM5sBg2Z5k6gte4txTmFxdTIx6j
	 mJFBg6Mb/DsyX9Kov/g8sUUaUlYNIHJUfJgYATSkETvPMzTE8nxZyHuHqkgWl67pOsZLx
	 I+Sfnd1lZ5xLl7r/7TqBEzRY9zlQWyBNys8k61FZ8mS0j1zg0mXOFrRgwGrwTzKfE0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fYANcze2;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED1FD606A68B
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 23:05:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED1FD606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fYANcze2
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1aefd1bf74aso1763252c88.1
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 15:05:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797203133; x=1797807933; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CaQXWOfhbWUnb7FE5hHk6TA760973dKb320hUMDYqnA=;
        b=fYANcze2ba2zgLw1cyaQE7PkqpD+jED/FgEf5mLwj9REZUPEbuauY1kN38Ul+6e4aM
         ahHH1q2K7gw0U9LpKpRKMvbhhQXTKMU3f8BqA7JCCm3ua+o6Unu6reXTkseLNm5+iz3i
         CmqL8IsdAIvXXUeoPtiqxBZC7DUbjgPGhXtZtGnEkYk6//YEwYZvHUgjvfftP5diOagN
         X5+Q5BdduGEYUCY29+86ockbozqBmwsFYX6SIK8QbZuOizfwqIeOTZp+MrachwpGD4Nw
         Cp0yxf4Wx1/nMgnFyeD66dUxmu+YP1RAt3zAJeogXXg6mkckefAY088NCgu5LALzVr9i
         ke7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797203133; x=1797807933;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CaQXWOfhbWUnb7FE5hHk6TA760973dKb320hUMDYqnA=;
        b=Tgv98HhqAOzKi4EJCCPu3ntzd/C5TShdMletrH/1SkvfkzMfsdkHsci/+EZDPvuaxJ
         VxtrByYNBQ95DdnR7XbB6Twyzn8kl7GtzZaEb3NDXPml08Czj8gpgEpRv41iWouu7Tge
         /blTZANyyOsZX6wAmeSlzmeGVZGIKfeG17NwN9YEQ2xd03aOljzco5oOjq2YHzQc1Y1f
         BAjv33pSwf85xYYuOwXAssC6ujgsYBqlf36dgYB2NBiRJV80h7YNAsWD6WHUBGX9m5IG
         etNoDVGwrdHglC4g3lQO6T4MUmpT3wNmnEfF0udPOmy1w6b0R5y0dPhJtVbTmKbMK8yp
         qiXw==
X-Gm-Message-State: APuU4Z9REYpHWQP07z3M1z+gwds5btmWEI0ThooMAtLkM099wqK31Ljn
	vazVhMg91ZxAAlz5G4CU9tLMq9T3cVa2mAd2EPEXNrDhwomnkwdh0p3HzefJIQ==
X-Gm-Gg: AZFdTZdEHISvgOH/QGxYz91XOPdrbVWkA5D6+KJNYl/n1zZ2Ze12n7APXpMagWiYBVn
	JwBMbd22cheBlCSIaR9ea+YWIZmy9KBjFIQdMC2HXscbqFVtV6xXKg1YUECYgiR3l2BgqWwDTmn
	Zs+rNOxun8aEDpsXfU6RRQ835Zkvgfff2lEIktfKiQmA59qxfcE3YKxxal6+HQ2SoUPEWLF8MAb
	7J8xZkEgn+plhba/qSvoIbSXb9eaaILVZtoCTNYQpGATO0V2VJhjnSFYKyhv3sD6AvcATG0Ca7I
	pON6Ht9gf2CZWATLVsJYxpT5xbrWOhaUcV/xFP5XCS4CfYMSQjt/QOrLMVBI6feypHNy8xIQ4b2
	jTLi5gjTLeALGnQ0e78zqwEa4JTj641XeC05SHe6x5XwqNssEhRkPfSKwzgAIecuh9kmx5qAaxL
	Yc9r/4Xs4hVXVXZFaLWYAfBRmhOfi8En0M19KSdA2BugihrCRAmwL9ndMxHcrAuxNF8J5ph5phG
	FGUFy6WlQRjmWJakvM50jJ3mnS9mknV54pUKG33/AHh0119XukOWCzlkpbJiyaYgQcENwG3qRJf
	zvpgd5Pd75E5YhiQ0VZU/X4kpG4XgQX47wA3LWHtidCYQ1HHiVHqbe8RcReRBQ55u94lzO8LNKM
	zirAuGQu3tmEFOVpIBj1IvYuzdNIyk2CQx7w6EsthqZA5p3k8p1aLUAdTcHjW62BPumk=
X-Received: by 2002:a05:701a:698d:20b0:1b5:4d7b:9ea8 with SMTP id a92af1059eb24-1b6216c00f8mr4424763c88.20.1797203133136;
        Sun, 13 Dec 2026 15:05:33 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:f1fd:eb00:2fcf:8370])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622149410sm17902188c88.10.2026.12.13.15.05.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 15:05:32 -0800 (PST)
From: Dave Seddon <dave.seddon.ca@gmail.com>
To: netdev@vger.kernel.org
Cc: David Ahern <dsahern@kernel.org>,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH iproute2-next 04/15] ip: sr: refuse an hmac secret longer than 64 bytes
Date: Sun, 13 Dec 2026 15:05:18 -0800
Message-ID: <20261213230529.2107201-5-dave.seddon.ca@gmail.com>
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

"ip sr hmac set" sends the length of the secret in a u8 attribute, so a
length above 255 wraps. A secret of 256 characters is sent with length
0, which the kernel takes as a request to delete the key:

  # ip sr hmac set 3 sha1        (16 characters)
  # ip sr hmac set 3 sha1        (256 characters)
  # ip sr hmac show

The second command exits 0 and key 3 is gone. A secret of 300
characters is stored as its first 44.

The kernel takes at most SEG6_HMAC_SECRET_LEN (64) bytes and refuses a
length from 65 to 255 with EINVAL. Refuse a longer secret before it is
sent.

Signed-off-by: Dave Seddon <dave.seddon.ca@gmail.com>
---
Before, with key 3 set: a secret of 256 or 512 characters deletes the
key, and 257, 300 and 320 replace it with the first 1, 44 and 64
characters. All exit 0. Now each is refused and the key is unchanged.
1, 20, 63 and 64 characters work as before, and a blank line still
deletes the key.

 ip/ipseg6.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/ip/ipseg6.c b/ip/ipseg6.c
index efd37227..d0e21998 100644
--- a/ip/ipseg6.c
+++ b/ip/ipseg6.c
@@ -227,6 +227,12 @@ int do_seg6(int argc, char **argv)
 			}
 			opts.cmd = SEG6_CMD_SETHMAC;
 			opts.pass = getpass(HMAC_KEY_PROMPT);
+			if (strlen(opts.pass) > SEG6_HMAC_SECRET_LEN) {
+				fprintf(stderr,
+					"Error: hmac secret is longer than %d bytes\n",
+					SEG6_HMAC_SECRET_LEN);
+				return -1;
+			}
 		} else {
 			invarg("unknown", *argv);
 		}
-- 
2.56.0

