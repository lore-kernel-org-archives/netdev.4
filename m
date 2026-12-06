Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796594387;
	b=yPUhZ1C5AepqTMWklnWsd3dYiTWWJXZUhSN5mkg2C7Sn8mj0TDyR/0vNCMnYpppecB4v
	 MJij3zetazM0jWzTyDYlW2M6gSqqO3hUj+adbM+ToJ/l2ramMRrS6yNvpDV2YBRO6I1il
	 VKPuQxCQtfeZwRfVLHw7naFF/bfEw7WGVoUm2pAu3wRSGicjWWqxTyDd+EBhUVYFYWcW1
	 I/3r4a9EnL3KIzuoHqDcbkP1J+dhN+n6rGqo2sInnGqXom9Mu287nlNenx27NPzyLMdAL
	 m+YPQb048u/DjxTInU+uLXCbzJqd/qL8A4snyFAcGiIltLT70L1BBBlzLkqwHOC1k3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796594387;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=XgfgkbVrop8imaaygh4VLN5/0+LXgHhf0aM3bIiKOz0=;
	b=QnI6G9PKsVMrn5lCDh7W/+5PP/TlZwGYBnwb/rO/NlI0QluUnr6zC5nlmaL/ajx6jEVj
	 aYJXJ4ChGALaAGDDe1aN8LB1RymBjrwEm38WQg8msSVonRenG2fxBk75ZTqvm8UlFeCT1
	 qkVXWGXVAVErqdd+HiUMLHUu26vZ8Y6Wdlef3wCt8cfrK4+DqqecLVQ+nmXJIfFBE3Wbe
	 /PVQaILF46DdtE+PWQ72FRwh4ZP+9BSi8cAEdlzTEsNtN3bkpuVfzns8NsROKJeRSFyag
	 5q0ZPK2u62rSI+ch4Tr5m8B+Xs4GgNpZyM0qnm4LYVl6oSL9Tw1YOYWS7pc1DzPpZyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="jC/k/oKg";
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23ABD606A31F
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 21:59:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23ABD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=jC/k/oKg
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-ce13249fff8so644185a12.0
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 13:59:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796594386; x=1797199186; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XgfgkbVrop8imaaygh4VLN5/0+LXgHhf0aM3bIiKOz0=;
        b=jC/k/oKgPifrEPBHuN4ScKs1xVBYaVz7lN1cqcK/Ew+fwCGvZ5k+jh8YuDwpB3XT/T
         acVXm1aTIT70NUp4nhQeKbkhrR74BWV9m7SW9QVgdm2mIXpEvS8KzefXFzPfWUoX+nvK
         6kJW2eHY4/dOHT4MP6MTDr70CICqBV20zy/vOK6fT9bTuqYLTeLH6Lb2/HapDwcVzdf1
         kcVdUvtc9tq1GZ3/zRzHtg8Pli5E03Alsw6DQZNTuUAg1I/jjpeg6W1VBxn5FxC6PgGb
         rXb90xgUL+YPu40h6TMfiOai3GuI5WAEe3Z3LCkp0uNGB5e+Iv8z2Hxp9BpYAqki4aa5
         rf3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796594386; x=1797199186;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XgfgkbVrop8imaaygh4VLN5/0+LXgHhf0aM3bIiKOz0=;
        b=LM0Kp3McRL81h1schezCfhHP1kP4/9SikIFY0G4XX4KVvKsOE6iRHTgTK9WI6GTzXb
         FOYpjNZVKAohPlNHk2R2hMaSXIrdUGB/+GQy4SA3DJROz5eqXImXC6h2xPYSlmUVqkVC
         LeKqOdG3nz/EbqMjGzZZGEHvUEvceywJWe76enhlzpTSAkq4qeHZguU4GHbJg2kYyb0i
         yar3wQn7y/0Hy1OhSUmG1lBl5Ux4GF5H31mW4V9E7jLfihwD6DvbFhIPSodAK1M3u4hU
         I4VDRYdVd+4XOzgajOxm3LfBAHrSQuXI1oCUB3V+EA2uC9Aco91ULNNpwGzUrWs7MIyV
         j+Ig==
X-Gm-Message-State: APuU4Z9r8yPR/7ZSBPuV6bSYvqlNaeYpFhaogg4uRTSvBR3w9hRB1fu/
	dr64376TGJgRXd1Lx+LYA3BJP09S52YZOpQvDl8USf2oiZdiS7/1enjt5DHFIVBk81VrZvBhtnI
	+MDGGXUg=
X-Gm-Gg: AZFdTZcIk+d26I5hsGwEioc4k4tGp+EgcVE0/dbUP8+qndUymvhRlR8Q/AKKxITeEbY
	6ykOJIRHFFbmxUnvXZxj4DpN9eNj2I8mkzP15/SXp24NqNipTG0fDGNWiOd16FxFQbKiJ8WMRuq
	/sfqN0edJrjbFO9uofipNRACyIPWED2Wf3sNQdPhIZ4wU5eLyPJUYIrbu2hiLDaq73yQFk3XLbD
	J/qxDpvPliln8p55wdaCbBpr+yry1RS/rMFUXsCMIms6bIJQ1EyVv5xoxbN5zDLS4QXYZT7vbx2
	q2wfO+vWh9Rf5RnGR0ZA5N0LD81tNykeX76sQNijSmrvFhwAwsIIZeE+jGRvrhMkF3XzQVOuEZC
	tl+DEKg0fE3CZq6VKGlXCTGls2QsAzpCvq2/j74wbPh1xX7OwXn/oakPnRazJjJPsz5qcNB/B1c
	vD89quGvx0DLQY0Eu05+DR9vkPV8rkP+0pfIFPToDUhjj9NgklCGphXJUPgPVhQkeFxfqPF5G4O
	Jd0AQSWtBdIBfHRT7vwoM5CNpsrvhNd4rnUH4YtC5jzZ8sedM973Zu/WagMgbY7uJIQEnQri/ud
	gcE0klaRXw0maljkcVeXdBYB0cwYzelgdLpHVdaRbxbm+j1u/7seGlhaLdrhgCf3/Nez
X-Received: by 2002:a05:6a20:2590:b0:3f9:5b4a:5b7a with SMTP id adf61e73a8af0-4155f015203mr6494185637.3.1796594386522;
        Sun, 06 Dec 2026 13:59:46 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1235643e6sm4138143a12.5.2026.12.06.13.59.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 13:59:45 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH iproute2] tc/em_ipt: fix error message to stdout
Date: Sun,  6 Dec 2026 13:59:43 -0800
Message-ID: <20261206215944.3469261-1-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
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

Message should be printed to stderr to avoid breaking
any program reading json from stdout.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 tc/em_ipt.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tc/em_ipt.c b/tc/em_ipt.c
index c6e9f8f2..b04455d9 100644
--- a/tc/em_ipt.c
+++ b/tc/em_ipt.c
@@ -108,7 +108,7 @@ static int em_ipt_parse_eopt_argv(struct nlmsghdr *n,
 
 			match->m = fake_xt_entry_match(match->size, NULL);
 			if (!match->m) {
-				printf(" %s error\n", match->name);
+				fprintf(stderr, " %s error\n", match->name);
 				return -1;
 			}
 
-- 
2.53.0

