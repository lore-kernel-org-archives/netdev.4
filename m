Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796778027;
	b=lQnP736tI4RjxpHfi46M4vBtiikieIqX0AlcJ5dAqq0xIbjTCjDLtT4fCD3fAtdeTChA
	 MS5+UlDhDq8wwVACy25PsTK2Rl8VW4Q0qJ1FH5LJKs8MFcGe59EvB7Rj4YJiYEnnU5gax
	 5pE2Z/A7QbqiUCCe9lq+0VEegv0etJEE7DYtrQPlnvSBBQLcGxKysI8xeVet8aJxevSGw
	 IirWmqrPfj24056a6zOvWOOwH5fA9hvpNn5Ffk1lpwtZdBHf4FyXMBlYr+eu4uWYvd5Mc
	 zAdQqLUQ1+ag0vSrL6nmdcLSr91+SDF1F0+JBFwoFMaeS6guXoMDTKv5CgHWwh6yX+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796778027;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Z92n30ufiyUzk1caSnW200a+mui7LLqoWOVauvSTEGg=;
	b=faJGVCQUHsSCAa+wxW6kbC9gtGR14jLkLYO7LP3CastX1euGJ2bUDA2VbBy60xIyBETO
	 VfHG0SL3Sc+mSlPssR+phFl1wCz0yjEGRvNpR0RUp/ZEix7n/lBHbJaCYYtoURipB2s0f
	 0NZelyvmg/obJIBeS/CMhnrOuX1xm+9O90xkofE/4uucxxZs4IcKdy9SP1S+qSg4ieiEp
	 ZQrRXROUCQlefhaudpNFMjz71jn0/pLzo8d1faMzFBbC5vacYY4KbMUn5IYguzwbLumF5
	 hhg2edNsYkSp+s+llU+uLuLWrwcyTiSevXEixjvt1WZ1icBk2ncFjZR7MVwlLyba/XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ypd9Oy96;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3B26606A69E
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 01:00:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3B26606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ypd9Oy96
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-389b2887035so424035eec.1
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 17:00:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796778025; x=1797382825; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z92n30ufiyUzk1caSnW200a+mui7LLqoWOVauvSTEGg=;
        b=Ypd9Oy96pde0m/9VEEyhXoZ/lPK9hh3MR7evlqPNy5KoZkfGzNBdlV6KkFP7suLrPw
         gICXkFUArHo0an8vN4Hyc4sHv/aGVl8BeaFsGkmlHF1czBevDL7IvaSgLiPPEjJCRDzI
         388oF4TRxhc4OjlZBALL8iP8LKQDbooCPPcU2AiD3s4ngzlgWATc632wqs7n7gV8O4Ip
         3PsswyU6/GL6XnavAubYaaXAjiNc18LeJNTpVCQVgYOjhQvh+V6MmNdRJEDlBkE5zuv5
         HwL0UouOY0nafYYpAdql4xpnWOumhkeQtumo3+RyMUW/mgIwYXRrkHCosB0xIWUsfyKg
         bR6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796778025; x=1797382825;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z92n30ufiyUzk1caSnW200a+mui7LLqoWOVauvSTEGg=;
        b=RCL+j/Bfz0Nbfe/FGZbHyPh6pR95aIohGKrXg251Sxghzki23MnEWVpcRmoVRmf4c2
         1du+DqQxTclmibYhcSbBgf0307gNRn609Ld5w9QL0xWW5cUE65BgcyMrcU5oAOPgEi6J
         XO05iRRW3JPN08bA29anSHjGezPSXaXDoDg5j6VfDAYpX7RXeCvysBsEw8iX4s5/jhyg
         3DzVHDvnknWCkCSzS3xNo6CbBj8f94SyMtzf3nFE5aY7VnpGqHBeLTqLDCNyKP9FvsNY
         2CGhDruEcBEAgEO0u/OtgoITt1Z7VwEf9Gm8iWebvVTXsiHSfAV7QCjTuX+guk+kNcqe
         29xw==
X-Gm-Message-State: AB4q+uF6KfkD7af85KeQ9XnOeLjq1RmJPo5YUZ1TFKQ3h1o9Kxo9p0L2
	+OP8fpsStVNqw26z9MnmEcl0fQQxOJua25B1SwAtWZmrhBlCKLf9B0lU6d2j7A==
X-Gm-Gg: AZFdTZfXiiV1xbVCzkP35NZnhbIy/K8ZvIvO1/bCLCJsqFzxBTSuHI2CS97VhnRaDfc
	CvAtl5ft8Ew3p49PqfKFXZt9qch0TT/dhKxB1hTSx0FcCmIczX/dHoEyU+sKx4cNMxdSl+qLi2N
	fNGrihISEoY+yeUSCZM/u4B2JUsIrn8OWpaLr/jdDKtBBws0RzBa63j8QuZEQLtSGkv43ITY7Od
	lnBoeZbZiIBt4c729ptx63CKJEhaPVgBWCsbmoKoe2FxalYIsI2QGNNIQ6SIExpy4aEYAOV9Nsz
	wuEFXEwBgwnxjzFbM66MLVp8rzAn0HaZNxiJTvK0Qd3VwSf/mDoifpYjbTmLjoqNfoIz6ElDodv
	iFyfB8rl1UU09C/+KmCk1qxguBs/DAViVtPpi9T3QOID3fkTbLKJ3u1PWcWX50yoVPdKdxkAlEt
	O3BmkUOZT/p3RiRpJzZiILeGJKRVUFTBmm6h7QCzNQnw8TaxSYrmC+/zVyRh/fmfpPTVa3DSqw2
	ip+XDkUxV7ORMJgq1HLu760xozoY061SveS6En2yqxZwfpgPCt655CuxkR6LTzxisIye/RMqdrF
	eTuQ9Mjcjy5RSAH2VFFVNumuOQsxo9L8hpTTohj6669xfVaMcM+40dTyYKGoK5LjudSx3RrwvyN
	i5rx/Hx3WvZkIUjywOV0v4DEvZE7PgXM/ygdKJiZlkVrpdA==
X-Received: by 2002:a05:693c:88d1:20b0:383:1bfc:f1c0 with SMTP id 5a478bee46e88-389bc5c9809mr1005010eec.32.1796778024911;
        Tue, 08 Dec 2026 17:00:24 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:2b5b:868d:da64:3608])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becad15fsm2108314eec.2.2026.12.08.17.00.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 17:00:24 -0800 (PST)
From: Dave Seddon <dave.seddon.ca@gmail.com>
To: netdev@vger.kernel.org
Cc: Dave Seddon <dave.seddon.ca@gmail.com>,
	David Ahern <dsahern@kernel.org>,
	Stephen Hemminger <stephen@networkplumber.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	bridge@lists.linux.dev
Subject: [PATCH iproute2-next] bridge: fdb: do not truncate the brport ifindex on flush
Date: Tue,  8 Dec 2026 17:00:23 -0800
Message-ID: <20261209010023.629652-1-dave.seddon.ca@gmail.com>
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

bridge fdb flush keeps the brport ifindex in a short, so an ifindex
above 32767 is not sent correctly. The kernel hands out ifindexes in
increasing order, so a host that creates many interfaces gets there.
With 32768

  # ip link add br0 type bridge
  # ip link add pa index 32768 master br0 type dummy
  # ip link add pb index 100 master br0 type dummy
  # bridge fdb add 02:00:00:00:00:0b dev pb master static
  # bridge fdb flush dev br0 brport pa static

leaves the port out of the request and flushes every port, including
pb; with 65636 it flushes pb instead of pa.

Keep the ifindex unsigned, as ll_name_to_index() returns it, and send
it whenever brport is given. Reject a value above INT_MAX, which only
an "ifN" name can produce.

Signed-off-by: Dave Seddon <dave.seddon.ca@gmail.com>
---
Tested in a new netns per row, with one static entry on each of pa and
pb, then "bridge fdb flush dev br0 brport pa static". Entries left:

  ifindex of pa   before          after
  32767           pb              pb
  32768           none            pb
  65536           pa pb (error)   pb
  65636           pa              pb
  2147483647      none            pb

"brport if4294967295" flushed every port before and is refused now.

 bridge/fdb.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/bridge/fdb.c b/bridge/fdb.c
index 05f093b5..70fc9a57 100644
--- a/bridge/fdb.c
+++ b/bridge/fdb.c
@@ -758,7 +758,8 @@ static int fdb_flush(int argc, char **argv)
 	};
 	unsigned short ndm_state_mask = 0;
 	unsigned short ndm_flags_mask = 0;
-	short vid = -1, brport_ifidx = -1;
+	unsigned int brport_ifidx = 0;
+	short vid = -1;
 	char *d = NULL, *brport = NULL;
 	unsigned short ndm_flags = 0;
 	unsigned short ndm_state = 0;
@@ -894,7 +895,7 @@ static int fdb_flush(int argc, char **argv)
 
 	if (brport) {
 		brport_ifidx = ll_name_to_index(brport);
-		if (brport_ifidx == 0) {
+		if (brport_ifidx == 0 || brport_ifidx > INT_MAX) {
 			fprintf(stderr, "Cannot find bridge port device \"%s\"\n",
 				brport);
 			return -1;
@@ -912,7 +913,7 @@ static int fdb_flush(int argc, char **argv)
 
 	req.ndm.ndm_flags = ndm_flags;
 	req.ndm.ndm_state = ndm_state;
-	if (brport_ifidx > -1)
+	if (brport)
 		addattr32(&req.n, sizeof(req), NDA_IFINDEX, brport_ifidx);
 	if (vid > -1)
 		addattr16(&req.n, sizeof(req), NDA_VLAN, vid);
-- 
2.56.0

