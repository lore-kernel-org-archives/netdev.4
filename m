Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797203133;
	b=ND50IAf0huN0vIni+CPAnPlC36rnAWvKIRmVFwNeURQosDJig/xwsw7/F4t8MEuDEEw9
	 1GEvPH7qZtC/0GQwH0ekyHd3FoKSTDS7krCrKKkBIm5NX+qCkDW1FiOBThyLOOjhkYQuM
	 +NQ1kmT2Gc8fYTYsCLjRJvr4VvBnSmqeX3v0auMTV8EvrtdHhJ60nHnwEpc5Al62BvvZR
	 U1nr3cKvdXdbrGcsZj7wFLjuUV038sQZy5ULzfom1ZehDl79jqUnd24OOpBe02TL+TDQ4
	 a+fK2H36jn9nGpyodN8eMIQMX8ph72bqDDf4ctuGHkr2e/JGzKk4SXIon8AGOj4eMvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797203133;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0OBMl4geVEeqi2C6QhiU9ysFQZztFr2TvF1mM/P89t8=;
	b=mxahlBYnkfurzAc5mScegODiMVFa82yveCC6cLpEAvmPH++renL57HHGKCBRTQEO9luD
	 QnqC/t6LRoEGf1SFTjh+clqoMIrlRsETkDbE71SXSRoHVKld3KDaMTBSyxSRk4usWZPau
	 b31y3jZcTcq8yiyaOhzSnaHCD1fYz32ON1Zvii3DKChONgcMRMtlKs/x3i3yrGJ/NQNfU
	 3RQMZ+I02X+qTbfXU7ClOet14qJDaf0hmfqgFY7TiVo91pQH3RyqjhjLhDavWzJDWJSp8
	 hqz0zM541I31/FhXTEHtR5JjiHN1AcpyQ3reUpuootu8OJU+a0Jv0BSpkKiE5Kgh7/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="LpLYnC/P";
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90DEF606A684
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 23:05:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90DEF606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LpLYnC/P
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5d60183f9so4112386c88.1
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 15:05:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797203133; x=1797807933; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0OBMl4geVEeqi2C6QhiU9ysFQZztFr2TvF1mM/P89t8=;
        b=LpLYnC/PHFDuoCNQF1epY+55AtwtuanF/pGNgdqCrFFsKEC0rbXNNkA7QJq/RC7F8O
         OsqLzsXl7/0ylLDES8LABwZVivmteD08bOBfOijKYklkTNGPjA69bn+p0Bh4r4+ZWYZt
         7t4c1iCk3zB+l3woNg7VGIZiclQAze6AeHzYhjkQDc8ffylwb9IEL15R806CAWbLurBm
         bY2yW/BqDnUTpvNbSc7+eFlPmO9ATIa/ckdyac2x3fYcO45GITOsMYkSSn0b3dTbtiy6
         84qpprM5Pun7IWPJ60VOB/RGpV5H/vrQXhEAN/EZOhj4aQXRj2IFRnzCupCITAbCPbM0
         ZDhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797203133; x=1797807933;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0OBMl4geVEeqi2C6QhiU9ysFQZztFr2TvF1mM/P89t8=;
        b=oLi0Jc9NtDxUs1XuiJBgsmYGa0x6O0PBGtEZ5Trel6NnsXGUPR1XiOFLU830dtQzs2
         eRBx+pl2Ca67mfMulwIYs2fmI6X3nz60U9hXbPc1DxxfzioCeXHrRtQNRsI2BptlwmZK
         n4PfUiXCnhbLpmNVPbf+PNlgsrYpyWXvZjpY+TbOKekBzpSVHz1d7FItymlskOHiEjoY
         CYPUKRb/NZfVzPe3HeZJKSB8e9oujiYfBNHTkP5fu5JNSIyPJL9AmDJx4N5UGvzN4tze
         +PRRoGe4ofqnPXtlCcieemToHqlsgvaBipfnpQjIqqzl5slFIsNVrNcsCbAfgCS1/zIC
         lrzw==
X-Gm-Message-State: APuU4Z/RfbjEMNj9etCGZTkJgIYwEEWvjyMc1evAqFEquhD8lGHVNfRB
	tZrinqoV9JnP7RKkV9c14qAxLCmV2OlFcXC/L4805kcmfuSiMba+rsE15RjLuA==
X-Gm-Gg: AZFdTZdkv9cRPoHr/ejI0JGSLFQdlO2sHTfTVFMoGli+F1VodPYp7dq2oOVj+GzlaKR
	sve0SlZS5FgpcPfAIa+35E8qlEwONNXPcfptJyz49oQxN/Sq7NdFVOvH5Xg8Sar5paybs7dRAL0
	1b1/9/3Rkjqiyk/O0v1uOe9DCcg4wJ3X9TLZyeLsLPKchwWtDDKTp7nkFK+GvV3khq5P+QXQSfN
	EgB9aJ32ihu2PmgvqKTjMh2IlSLXkalEeAxaBkU0Ok1T6ed7rNXsubAMpEy70pFq0fZtNjWMXN7
	rcyONah7iwNl9MtePImGbtjkQrQUpfOos/SESqrqWFmhA/z2RVI+LEZYtPBcC7kX3qiWtwUkqVt
	pxhknW3k2b09+e4QerbhfhVBfYcdOrzIkQSazpXCara5jwVN/YnY0lQ36QQwqywknWaUcRMpeF2
	vRX/NaWt5CpmxWQEDPCKqMYI0TYS/mardckoEqRwMRzmq3m07802bca0OKdeYDT9bc4jkDgipYz
	sWl4a+zxHZiCg60F7R2IJIkXs41XnRHBmRPjqQ5MLbafr4EYuD+KeiKU257hQrQQuETNUthEx94
	SyHG38/TbI3uMvXtlZ7FwVnyV8YMZy3gqzuPm6C12LGJMV6PrtAcpwTHgnH2qpNDidyfJBR9tPP
	S67TfEBxYQgGMfU85wIIifQEXykjpci6hM8jju8CrgSoSMQ==
X-Received: by 2002:a05:701a:cc8a:10b0:1b7:7395:e3f7 with SMTP id a92af1059eb24-1b77395e5ebmr664909c88.37.1797203132512;
        Sun, 13 Dec 2026 15:05:32 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:f1fd:eb00:2fcf:8370])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622149410sm17902188c88.10.2026.12.13.15.05.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 15:05:32 -0800 (PST)
From: Dave Seddon <dave.seddon.ca@gmail.com>
To: netdev@vger.kernel.org
Cc: David Ahern <dsahern@kernel.org>,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH iproute2-next 03/15] ip: link: return the afstats error
Date: Sun, 13 Dec 2026 15:05:17 -0800
Message-ID: <20261213230529.2107201-4-dave.seddon.ca@gmail.com>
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

"ip link afstats" exits 0 when the device does not exist, and when the
dump fails, because do_iplink() ignores what iplink_afstats() returns.

  # ip link afstats dev nosuch; echo $?
  Device "nosuch" does not exist.
  0

Return it, as the other ip link commands do, and return -1 from the
two dump error paths, as "ip link xstats" does. A missing device or a
failed dump now exits 1, the same as "ip link show dev nosuch".

Signed-off-by: Dave Seddon <dave.seddon.ca@gmail.com>
---
The two dump error paths were not reached in testing. No other command
in do_iplink() drops a return value.

 ip/iplink.c | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/ip/iplink.c b/ip/iplink.c
index 6b325e20..5af0be0f 100644
--- a/ip/iplink.c
+++ b/ip/iplink.c
@@ -1704,13 +1704,13 @@ static int iplink_afstats(int argc, char **argv)
 				      NULL, NULL) < 0) {
 		perror("Cannot send dump request");
 		delete_json_obj();
-		return 1;
+		return -1;
 	}
 
 	if (rtnl_dump_filter(&rth, print_af_stats, &ctx) < 0) {
 		fprintf(stderr, "Dump terminated\n");
 		delete_json_obj();
-		return 1;
+		return -1;
 	}
 
 	delete_json_obj();
@@ -1835,10 +1835,8 @@ int do_iplink(int argc, char **argv)
 	if (matches(*argv, "xstats") == 0)
 		return iplink_ifla_xstats(argc-1, argv+1);
 
-	if (matches(*argv, "afstats") == 0) {
-		iplink_afstats(argc-1, argv+1);
-		return 0;
-	}
+	if (matches(*argv, "afstats") == 0)
+		return iplink_afstats(argc-1, argv+1);
 
 	if (matches(*argv, "property") == 0)
 		return iplink_prop(argc-1, argv+1);
-- 
2.56.0

