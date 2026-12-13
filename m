Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797203135;
	b=DjQR9tjXs4eHprZ65GtTIjbx1EpMMysosABi/pBNRnumxCy/Csn6uHuTVcNE43dsNNC2
	 KvKt6DpfNHjOvBkBGtO+r+KdWzffPTSfFb0CXhT4x66FJhfRyaT+JlYgTZsjiKOquCG9n
	 p/V+6hJxRXBqGVjos+SU4ckTEDH8uyOKJVQ1NAjp2A4xvEuNetBt9QpiijnMpISUsWCZw
	 OGm6c8iFtEf/xOdWEVXfMrGkDlqQJCOPMMN6Iw/+IyluiRTva80jPjzjCdC7F3xy3IBtv
	 MxphOqu4vVlnTLvregvP83CXUZA4DgVeeFOkMWAnCrJ1q6snHpJguP+FenGFYF7dhLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797203135;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bg4EdQTZi6hSxQ+QVhiE4F0Ci6sx/HOhsNzDdaUAV54=;
	b=0RBG3jYdl9pYcthi1PaXx19cnSJKLcAuNsp2Gz2b7RD74ni55YoDbsXiIPS0E/XRQcE4
	 bQvJIYfDxnSp6jifHgiKrHOx38ViBe1AsbjpXbscuafjDh1rEEzoYBSnvEF3AB/BLAQeN
	 vwi4sLBv64eJ7MkxBETktmprYwwWEzpBI9wgsk4I6UE6uFBXmJlTXkaFLt3fBCR6+P5ND
	 fkC82Uw3LbOrnPv9K0LbIRRa4mAgYd0BWXuoML9Ov6cCzZKnBue7Kp8MquvCOs3mtCTvi
	 P5nrBdHCwDy6nwfjF6uGf9HaxkGhFBLrUWaWTbe+50p+/Fr3BtAtEQLY/SKC4/6YNmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZnqkTnDm;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D62E606A691
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 23:05:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D62E606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZnqkTnDm
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b5ffcf1681so3340037c88.1
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 15:05:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797203135; x=1797807935; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bg4EdQTZi6hSxQ+QVhiE4F0Ci6sx/HOhsNzDdaUAV54=;
        b=ZnqkTnDmKOg4VDvnRSBOK5T/SiaxA/CaYBTPaTqX2vFLkEEqSKZ8hGN2tyK/g/Cvkj
         DFNumxCczf5YxSiR45vyXy6lATKvdXvbk0JhMBTH9XU/ULBA+WL+Zu1eJc9SM2aT4Doj
         JOyGz/l9Rc35/GXZnoymRibtZI/EBLYPQEeowDw9qX7xxTRKJWAVCYbboldd0EL2bGeU
         D1c/cuI3rnxcdW8CWbbKYEHGHr9IjUUrv+tp81B8BVcin+PKg3nGTmxLmNujpXhYkt7B
         LmK/6T9OF0XuWXroHdkjM2+Kvqb22QoCt9VLUxIRikdalPa317P6+A9he0iJbzzyUZN1
         u3sQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797203135; x=1797807935;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bg4EdQTZi6hSxQ+QVhiE4F0Ci6sx/HOhsNzDdaUAV54=;
        b=YBzFCXd/KwjHc5hsWpMIBT8SVfDB79qxk93+8r5fVpc2aaAlM1ahSVaQqhxkoV35ye
         gs7TZQ7tM5qzkLMEYP5oLNfiuVuGgPPHhXdvTcon7ka0EUDFRwbbkQ0Yr4de18VrKVjP
         TCiQlCMeM5aiYxQ5yh2vvSfJVGakoPK/72o8UIjTZhOFLo8Nuz6XJdEA1hNcHgkwEbfw
         G8p5wqvjTL1JCToHE65GPKshy1ZUeIx/e1dm5zYzyuoeqjHjgs/iC8RRxMcK/54ShhjO
         d6ojpvgMfqtX++ERGvg8U0i8p2p+t2SBNmhx7oQuswaUM2iW+/tlm+7LcbM0hhbxd88W
         nChQ==
X-Gm-Message-State: APuU4Z+JfTZ3Ru2JR4M3NhKC8uzwDDkBdmVTnffODsvDtijV/49j/IPE
	9iH7+hgUFqyjIVcLZzWBOpfyxzUnE3EEefhH+fXsV3RO/WvzXGvjqdSNMNyWGg==
X-Gm-Gg: AZFdTZeKUD2/+IvjIeS/xBAtmd0HNQEOMI7MKmjLycPJqAFE425z+arTDMTW6coFAoK
	CoU791zleABh39mnCAImNAZKA/Bh4AfrWDagvBlz7S1IHMAPTGHplqBo3sfeY3mN0z1GxsYIzmA
	kDIKVI6l/x/EoJcOosrb3sxiVIBcWyMNllVrqIaZeqTpnxq/H7al/rWwLGmWBqp+heMuqfcVMmj
	vCT+gtWriFuokoE5UUtyv/yJjmeFy+pryuQgjavDO+5LBtkx6GEBI7pZVRjRFeKJC1+Mocr6UlO
	2vW5bhLbg4H06ueyeN2muvWJju7xk51LUlAauRXbiGW85fJJhktWNZADwVvEI3dOkmVjSZVqNOv
	wNMZHBaSRwx9DfSW5lapLUX6Y0pokOzdhuZHx2VRXn+s+s31bWFnd/H6abSo7jfZWojTA65I9ba
	P+J8j1lG1KaHT2nvhTQ/2+59rhsXLle4iW0CsRs02gl25yCMy2THGRjVLtOPffm1LW9dKCRf2cp
	1iwf52BxHglEaJHpVSNwtta5j4NwUu2rnwtm4MKskIQv1yYVWbmOAKLdw3rMEbQ6ktEon3oQ2Ha
	ssRCQ8W9qM0DLMf24UvB6yStPGyh3x/ul6mdVKC4TBeG6HxmP8l1AQal117NdofFd8/0yZS9ewp
	+s1vi7mCQ2PQsgTxPrAJl4JGnioad2wgBKw1gnMAIW0YjMA==
X-Received: by 2002:a05:701a:ccdc:20b0:1b5:1c22:6fea with SMTP id a92af1059eb24-1b6219c0108mr3955475c88.0.1797203134497;
        Sun, 13 Dec 2026 15:05:34 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:f1fd:eb00:2fcf:8370])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622149410sm17902188c88.10.2026.12.13.15.05.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 15:05:34 -0800 (PST)
From: Dave Seddon <dave.seddon.ca@gmail.com>
To: netdev@vger.kernel.org
Cc: David Ahern <dsahern@kernel.org>,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH iproute2-next 06/15] ip: ila: do not send the request after a parse error
Date: Sun, 13 Dec 2026 15:05:20 -0800
Message-ID: <20261213230529.2107201-7-dave.seddon.ca@gmail.com>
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

do_add() and do_del() ignore the result of ila_parse_opt(). After a
parse error the request is still sent, with no attributes. The kernel
accepts an add with no attributes, so a mistake in the command installs
an all-zero mapping and ip exits 0:

  # ip ila add loc_match 2001:db8:1:9
  ila: missing locator
  # ip ila list
  0:0:0:0     0:0:0:0     *     no-actionuse-format

Return when the parser fails.

Signed-off-by: Dave Seddon <dave.seddon.ca@gmail.com>
---
Before, "ip ila add" with no loc, no loc_match, a bad csum-mode,
ident-type or locator, an unknown dev, or no words at all exits 0 and
adds the 0:0:0:0 mapping. Now each exits 1 and nothing is added. A
valid add and del work as before.

 ip/ipila.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/ip/ipila.c b/ip/ipila.c
index 2590de9a..86cf223b 100644
--- a/ip/ipila.c
+++ b/ip/ipila.c
@@ -265,7 +265,8 @@ static int do_add(int argc, char **argv)
 {
 	ILA_REQUEST(req, 1024, ILA_CMD_ADD, NLM_F_REQUEST);
 
-	ila_parse_opt(argc, argv, &req.n, true);
+	if (ila_parse_opt(argc, argv, &req.n, true))
+		return -1;
 
 	if (rtnl_talk(&genl_rth, &req.n, NULL) < 0)
 		return -2;
@@ -277,7 +278,8 @@ static int do_del(int argc, char **argv)
 {
 	ILA_REQUEST(req, 1024, ILA_CMD_DEL, NLM_F_REQUEST);
 
-	ila_parse_opt(argc, argv, &req.n, false);
+	if (ila_parse_opt(argc, argv, &req.n, false))
+		return -1;
 
 	if (rtnl_talk(&genl_rth, &req.n, NULL) < 0)
 		return -2;
-- 
2.56.0

