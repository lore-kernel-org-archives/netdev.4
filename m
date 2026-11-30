Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796065880;
	b=R685t7r2c3MbNGaSMvbRHbrT+7UYkbY1fgVamayJY3N6ye+bcxTCj54RC3jJvTD0GLJH
	 UC5jqF7xEy9tTh/gGjQdxpQ4LrbOXIxY7iIbMVSnvI7NBxQ5Bwq7+CiCSbcT4FvAYFMAu
	 6Q6FQchXczU14A4YMPIsUruFrDXElzkPzxdQqCuCTzbtfgOrVtD6Zy5KsGJ7Egu5FQXq7
	 j85hu34jV73DUbL1h8ljP2eJ32mIxFIjdhuHbz/pfQjm+IV9t7yHHbc+9M5NTAT9HhVjL
	 ZbgMHntkjvN0sDBfPHY72Cm/xtx5P2EWQpv+sUJNfFP1Skoh1dpJ1U9P8SW3uk5hX+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796065880;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7zC6ZOVRqGAHduVpoQl0GWF79U16s9RR81+Y7insA+c=;
	b=UOuXtAmx2RU20nxMYhpGa6D/Yl5b6EobWAV67FcmmwAxFi91Tjm+7k2oDwH1Cfvr1q4J
	 I3A169BN+qUdP70EueNqffzUMlOsKDn6ohgyDnur/nP821MKG29RRics4jYknHTBf4cO9
	 hhHgXTAMa8ADoNfiZc6XZk+tIkMpM80hhnua5/Im4I7QSo7f+jPq2IsFxIafkzn5tBXar
	 2L7fjZz03MFBnxXdFIZa/sPWFHqdEHw1wYcS1wkKcKTJWw4H/3nWh0aEOP7vNOZsi5TEy
	 AVohbAVBkaCDzCSzgl9xHY2XlUwtNMDza3lz7dY7khkzvQkZXlZ0egrVqqTppqtLoIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="Z11nXm/i";
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0A63606A32E
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 19:11:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0A63606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Z11nXm/i
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b59bcb3301so122880a91.0
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 11:11:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796065879; x=1796670679; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7zC6ZOVRqGAHduVpoQl0GWF79U16s9RR81+Y7insA+c=;
        b=Z11nXm/iParclhRTJ6z2XY2juQDRMCI4RAeuLK3fo4wLN9SDrlApy6CTfrQsgK41c7
         UrxIq3npXmOKeXfkuuls2YeTbDv7ZUjNmDGklnZBYdTEtHIPu+OqTEwcTpU6Kjke+7Rm
         CzVhMLFuRQQP3cSM/sxnOzJ2Inkc2etu1G/aW83BXvb9ZbzBixBC6XJAvRJwjpQ9TjUV
         K/K2BshzF37Flx6U7XCpkG4fNfMXNArPcsukE7LVd2N1GDV89oEvrK6cdFEySYMMYEwF
         2FdieuybpvEErUFkSX6E2JL6+syaOWLdQMajKSdE0KHBL1a080VtQefpvAB+inMqo2cT
         y+tA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796065879; x=1796670679;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7zC6ZOVRqGAHduVpoQl0GWF79U16s9RR81+Y7insA+c=;
        b=0Lvtf8sqik7f25oVDgdUROUkP5VjvzoJbYINVtre32eT/YXSyJwRqSBrkHmyuSnG29
         nsXEN3ASrhOmJDR/cF8kOjPY/MguCPM6qg4Q+za8yqbilU7ozEJ9r1JKjBrXJeXfN2XA
         k+9ZXDc3HChe66/as1AzKqqbY4NyNUAv/ejoQzkQjVs31fALtVgpHqYOYL4U1aL70Oj+
         3mdVY8c3G2aLwMc900KAgp5iz0X9zoxRyZS9zjECaDZyx9LvvEsvHuC9xpqf7rw2FoRB
         5BCZpZVrD4ooMMUzTpG/GSya0lb5755OgjahhTa8d5UGPqhErIl5b3qqIX8ud1hhsm6e
         XxQQ==
X-Gm-Message-State: APuU4Z8PfbeJgEjtkbm3b7CYvIZdg96zJvWr/eU44P1c0PVuK6ibD0E5
	UawO04LMI8UpAzDQQPapDx5mnucwjHJs7CW3lOO5/R56GILAIX7w/x1ODGs63ceggVonssSnAuR
	JIE5DaM4=
X-Gm-Gg: AZFdTZfxujsIIamw5PYuOIFczrum5i5/etmXS20OFkdoiikhNQ5vPCGR1YVQQLke6u6
	6pnqSedJUeeHyJsaBhqLhiPYDtxL1Rb51DSgvzYjfUTDJhAlvYGYqvXjGebqVLFirYFohVbamW9
	GF8tlIfIyxXfpe572316cKsa/Xq0ntxEsPzzXGe36XKYcyCTqns0GDYnl+FshoNxPdy/sZS7ZlH
	ARqjI3BaT0HHpWrF7HNmckA/OJYpfedFnXfjU3zSW1Xbd51A0Xd9NvDt60g+E0VR/nFSHG7CExW
	Uy3PFqkjE5N3XjbPUgbPw7GbUaVTAAkwBZYhpgJ15wnAYO9/1Am04xaZKjFYII6AJdduiMvbPef
	XLD3ZH7twaXZRD6ffzlMSxo3oDZGJwysj4QOo8+0+eq2tXDnOj/ZNcputDV9ro3VZNKj4ECoQWt
	5nS36dXGyByeCJfFGM/LlAcxFg55pq+NqgCaBMs2TL2r07v9LT4KxoGmtaalogqaXoKx9m+Xdbb
	N1nNFDmagE9QtvQjmHfuLjkUTqeZ0N0HI2auDg/z+9FzYXo+opKyCR/9Nh03VgmWMyc4cSmqnDR
	J4yYJhL2YTYECV1rV3QHhi0HgrW2C1xphtX5jrU0usL1dDze3E9+0UCi8/Y/uj/7k7ys
X-Received: by 2002:a17:90a:e54a:b0:3b0:9310:b255 with SMTP id 98e67ed59e1d1-3b41c961506mr16495781a91.36.1796065879307;
        Mon, 30 Nov 2026 11:11:19 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b40f4312dfsm55591195a91.3.2026.11.30.11.11.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 11:11:19 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH iproute2-next 06/10] ip: rename and drop shadowing locals
Date: Mon, 30 Nov 2026 10:47:07 -0800
Message-ID: <20261130184752.545119-7-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130184752.545119-1-stephen@networkplumber.org>
References: <20261130184752.545119-1-stephen@networkplumber.org>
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

print_linkinfo() declares char *name inside the LINK_NETNSID and
NEW_NETNSID blocks, shadowing the interface name in the enclosing
scope; rename them to nsname.

filter_nlmsg() declares struct rtvia *via, shadowing the inet_prefix
via used for the gateway filter match; rename it to rtvia, matching
the local used for the same attribute a few lines below.

ipnh_modify() redeclares int ret inside the hw_stats branch while the
enclosing ret is not yet live; drop the inner declaration.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 ip/ipaddress.c | 12 ++++++------
 ip/ipnexthop.c |  1 -
 ip/iproute.c   |  4 ++--
 3 files changed, 8 insertions(+), 9 deletions(-)

diff --git a/ip/ipaddress.c b/ip/ipaddress.c
index 976fe83c..94e98102 100644
--- a/ip/ipaddress.c
+++ b/ip/ipaddress.c
@@ -1118,11 +1118,11 @@ int print_linkinfo(struct nlmsghdr *n, void *arg)
 			print_int(PRINT_JSON, "link_netnsid", NULL, id);
 		} else {
 			if (id >= 0) {
-				char *name = get_name_from_nsid(id);
+				char *nsname = get_name_from_nsid(id);
 
-				if (name)
+				if (nsname)
 					print_string(PRINT_FP, NULL,
-						     " link-netns %s", name);
+						     " link-netns %s", nsname);
 				else
 					print_int(PRINT_FP, NULL,
 						  " link-netnsid %d", id);
@@ -1134,10 +1134,10 @@ int print_linkinfo(struct nlmsghdr *n, void *arg)
 
 	if (tb[IFLA_NEW_NETNSID]) {
 		int id = rta_getattr_u32(tb[IFLA_NEW_NETNSID]);
-		char *name = get_name_from_nsid(id);
+		char *nsname = get_name_from_nsid(id);
 
-		if (name)
-			print_string(PRINT_FP, NULL, " new-netns %s", name);
+		if (nsname)
+			print_string(PRINT_FP, NULL, " new-netns %s", nsname);
 		else
 			print_int(PRINT_FP, NULL, " new-netnsid %d", id);
 	}
diff --git a/ip/ipnexthop.c b/ip/ipnexthop.c
index ae6a28d4..fd854f89 100644
--- a/ip/ipnexthop.c
+++ b/ip/ipnexthop.c
@@ -1144,7 +1144,6 @@ static int ipnh_modify(int cmd, unsigned int flags, int argc, char **argv)
 			req.nhm.nh_protocol = prot;
 		} else if (!strcmp(*argv, "hw_stats")) {
 			bool hw_stats;
-			int ret;
 
 			NEXT_ARG();
 			hw_stats = parse_on_off("hw_stats", *argv, &ret);
diff --git a/ip/iproute.c b/ip/iproute.c
index 067569c2..ce7c9ef2 100644
--- a/ip/iproute.c
+++ b/ip/iproute.c
@@ -259,9 +259,9 @@ static int filter_nlmsg(struct nlmsghdr *n, struct rtattr **tb, int host_len)
 		int family = r->rtm_family;
 
 		if (tb[RTA_VIA]) {
-			struct rtvia *via = RTA_DATA(tb[RTA_VIA]);
+			struct rtvia *rtvia = RTA_DATA(tb[RTA_VIA]);
 
-			family = via->rtvia_family;
+			family = rtvia->rtvia_family;
 		}
 		if (family != filter.rvia.family)
 			return 0;
-- 
2.53.0

