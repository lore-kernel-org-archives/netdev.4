Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796863354;
	b=0cbS8q6uP4pO9Tx6bISDCnX4IqCCYXjxmbbLuRMel/M8Rgdv7Ob+ODm2xVCj/f3qsU5C
	 iOLnkuvQN+af/8b8WdG+rjse0RbuFqLSDk7/pGfx91VSx5KjrLrRPRqNH3c65SF/Eah95
	 3YhTdTF9kjRKc3g1Stmqw1eRP1bKpDZdLCQfdS/aqOJ8Nuhb6Qp8t+I/oEsDVc2NPO7Av
	 ZbMkYoxmXlnbNzA7fCEpml1NVbaC3w93EFw2WtfAkDTOsxOFtM5Y31DzFKQAkyx+6v4OK
	 4sr21Zjnsia0357DAELXpgr8PL7Ym6bwMABAXnSHzq6xBNX+w3+H2chlxiRTd+Ibo0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796863354;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=llpPIarkhThJgjcxARA2Y3Uzz8J4NmHKgxoQIRQtvKY=;
	b=fJbtbk/3uJIHu7ZeYSu9FulnZ3CNZ3QFHoO1LZUi0WSY1qnYLEqI5hOTGOz8S8U41R2h
	 nxCJPOYISWk5HbZmut4cT2niLyXx9Bf2h6aEBEUY8JwoQS5LaVfAc1N5xSAhSW3sF6eau
	 o0UPWRFY7ChlGG0CmPex1Z2DOukClI9DIVW2b/3bahoZT42ZCmoQ9JvDi15JcAdcFsJdw
	 IWN5d0BPjs6x5GI5xCjAPZ7IW4ndMyfcdDNyfnf8PWP9qsFlkb/QfvJiZJ3gp4Y1HKXrU
	 tCZl1CGblpq7vPH3pqqdUBh8uCF4K0iuV6/OLgXs4gJem34TtuPjw/UT1YwC6Foe+1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bBxi4qbQ;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01893606A327
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 00:42:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01893606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bBxi4qbQ
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1a2761c69fbso3160307c88.0
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 16:42:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796863353; x=1797468153; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=llpPIarkhThJgjcxARA2Y3Uzz8J4NmHKgxoQIRQtvKY=;
        b=bBxi4qbQXXpYA+uv7eegXc/6Hg/SGlqaUW+djzJHs7bq/23nVCw12wssmnLIc4jPaQ
         HXemzHQkcyKSTZnuhPj7pxBc8/g1/FfXgUVgxlgSsZvaN47M+aLpd6q0wGL/iSr1StYo
         bSuEg2uTYbgr33aGUaFosTMVkuIpKZS0tVBLCjweWYFJmzO7v2GeWo3IpJqp0DUcO5xw
         Zx2zbF+Epx2dpFKpZHsRwr7dmu4/7Y+cKiNzfM7a2CyeFeV0Q/tbkVgNekohuZ2sGtyP
         OTrswqPYQlQDdrIoabwneaghvNjY9rRhtKfpDVnK5UBFwnAzcUaXkERQZP4z8RsZ7koS
         chug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796863353; x=1797468153;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=llpPIarkhThJgjcxARA2Y3Uzz8J4NmHKgxoQIRQtvKY=;
        b=dygCgcSXTXmPJFnzZin88geGC+bqpmyOsF+bNBktyIxAcqkhC1uE7RRDCJX+N4VQhj
         pH1sphDEBc/dD8b3qJc/IvxvzhDFOKyaWQQgjvhkTsJKl+35I4Zu6SCB4Mt98C2whw42
         alLJXhBjCH69ZmcfkB1AZUqYCozjptLmuwiB2kB0PCUQDXasJpraLmbdqMDD4Htrbh6v
         vp2k3SlzQKp3sV4yoDSA2XaH6WDsNXUbey9MLixzg9JzVlfllpLDvqWZou7nR1sOZaVx
         E0kU9+a7rOpmT65BaaIxRZvGTKhXLz6PjY3I/tUgOvC+ubVPf5gkzV9ihFtY/6f6G8o3
         WsPw==
X-Gm-Message-State: AB4q+uHtUx/59ZFLFcP3u4q9HNi81tkVpI0FyK2TUPRkmo0knd33/C6b
	TIz82zTSf3y1p9cqtTVrwK5saXi20WY/RNdjXgpDWCesS+QK+SzcVRhwKbq9uQ==
X-Gm-Gg: AZFdTZfiwuahZ4KVFCF/1AjrtxN1kWEWzs0oLcD06qrQA7wkXKfcYj5XxDM5KqMYUYy
	S1YvMWDNDf7BtoR+8u1pLDiBQC7ZZNzm/dJexdnOHxjVeQ7aV+AWbvuc06PLJkun35ipPrvmnqh
	RbOK9NQqmG0BQTOIVAVxy058VAR6IMiXMKv3INrm8Rhhtsxxt9D7rvj+A1cBuMC/gUA6JeJAYek
	MmX6Ysge5oO66EZAV3TackU1EeLcHX7+cf7uVW7yKQN/Y+BaiIPrKdzIl7OIix5oUGLTU7EGMBn
	thbJqZjpPGp/QeejVx4lTfqmygAvBE5m4J+2/rho3gLoaWqBw0hOsoaIR6Yv6jIK8ZBQzUIXRml
	REd/5RySW3IlWm3u/pYsMfoMH3oNa0rRjc/EUNknTOzbsJfcFm7LagMpsCjGsGOMl1enQqkBdIS
	ap64RlojMSr/2dHpsB1waOa8grcyvJmGOE8HflGw2K96hw84D7AR82MD1Ko13eyQMYtNdqZ79Eq
	A28ixMG+RPgGr6amVvar6/1f5issKTXlRlSY59apqEIuniAcZYsEE29rX0W5AKy4Nu1SqHiXVuX
	wz3Qgm5nGDAayWaBsk2qDTvVSbA+D6LYvRZaHkYWCPQvxa+YkNUxXyt8uSC9me38+w3XQlifpPa
	z4+//sTsCVa9pB2n12QV31tHTqIi+KfAFdcRbK2D8+cjhOw==
X-Received: by 2002:a05:7300:f80a:b0:389:9f31:5600 with SMTP id 5a478bee46e88-389bc5926e4mr4335299eec.38.1796863352803;
        Wed, 09 Dec 2026 16:42:32 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:938c:785e:de19:4304])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef2683fsm13741808eec.9.2026.12.09.16.42.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:42:32 -0800 (PST)
From: Dave Seddon <dave.seddon.ca@gmail.com>
To: netdev@vger.kernel.org
Cc: Dave Seddon <dave.seddon.ca@gmail.com>,
	David Ahern <dsahern@kernel.org>,
	Stephen Hemminger <stephen@networkplumber.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	bridge@lists.linux.dev
Subject: [PATCH iproute2-next v3 1/2] ll_map: parse "ifN" interface indices strictly
Date: Wed,  9 Dec 2026 16:42:29 -0800
Message-ID: <20261210004230.600248-2-dave.seddon.ca@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261210004230.600248-1-dave.seddon.ca@gmail.com>
References: <20261210004230.600248-1-dave.seddon.ca@gmail.com>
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

When no interface has the given name, ll_name_to_index() reads it as
"ifN", an interface index, with sscanf("if%u"). That stops at the first
character that is not part of a number and does not check the range, so
with an interface at index 5

  # ip link set dev if5x up
  # ip link set dev if4294967301 up
  # ip link set dev if-4294967291 up

each brings up that interface, and a value above INT_MAX, which no
interface can have, is returned to the caller.

Parse the number with strtoul() and accept only decimal digits to the
end of the name, with a value up to INT_MAX.

Signed-off-by: Dave Seddon <dave.seddon.ca@gmail.com>
---
Tested with a table of 29 names: 14 failures on x86-64 and 15 on
32-bit x86 before; none after. "if5", "if005" and "if2147483647" are
read as before.

A name that is not all digits after "if" was taken as an interface
index before and is "not found" now, in every caller of
ll_name_to_index(). A real interface with such a name is not affected:
it is looked up by name first.

 lib/ll_map.c | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/lib/ll_map.c b/lib/ll_map.c
index 21dd1249..cd7d3a78 100644
--- a/lib/ll_map.c
+++ b/lib/ll_map.c
@@ -9,6 +9,8 @@
 #include <stdlib.h>
 #include <unistd.h>
 #include <fcntl.h>
+#include <errno.h>
+#include <limits.h>
 #include <sys/socket.h>
 #include <netinet/in.h>
 #include <string.h>
@@ -254,11 +256,17 @@ const char *ll_idx_n2a(unsigned int idx)
 
 static unsigned int ll_idx_a2n(const char *name)
 {
-	unsigned int idx;
+	unsigned long idx;
+	char *end;
 
-	if (sscanf(name, "if%u", &idx) != 1)
+	if (strncmp(name, "if", 2) != 0 || name[2] < '0' || name[2] > '9')
 		return 0;
-	return idx;
+
+	errno = 0;
+	idx = strtoul(name + 2, &end, 10);
+	if (errno || *end || idx > INT_MAX)
+		return 0;
+	return (unsigned int)idx;
 }
 
 static int ll_link_get(const char *name, int index)
-- 
2.56.0

