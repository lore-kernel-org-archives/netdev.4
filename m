Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796364973;
	b=ag04FS+ANZNn13QWS31J9sinYHiQDKNrqa8XmvYjA6fglui1uvUs7wWDNlRmm5HY1Zgp
	 fVRQPy5w9swXXJa//w5eD36rZ+ekm7UmsqstxEM+R432A2uL3wktGnwPceIhRi2HCnYO6
	 YaQNKDlGJU7+9dLJUbOglWZd9kwre0ghxUwfoTJlQHC/ejlSdaWvskO6M5RwZFFCf/MVq
	 13dph8LMsaF866APMXhuYV+0tlBxjf7FkrkHaFSxxpSmo+PulB5XRZy6xdWYIRClFqGLy
	 B6ClIF0v/0I45VQ8HRviCrF/FXWH7rZcmJJrFvesBGrtY90iwsoL2UHE/2t/Er78VtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364973;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=oi9M5NjE0sVDv5KzMtZ0p8UJQXWZVQ2NuUEwJM15rxM=;
	b=39Wui/23xCzjBJZm/AhMvCkzoDknS8+C4uQ/yQbNw242GsgoyNfY/eriKpr00/Y7I+0f
	 GZ7chzgzwWbegQWXJbT7VMdThpg9r1xOp5iZgLndkoY+42ObCxO/f7OFgLQwaysRmYIya
	 ieu3kCl0cC+WWr8uMfojhCu8XLLpGQIztUp9clue2tVMs2AQdyKQKvAOkaQ5mNZ6tDvpP
	 gQJdjzRwyI0bemJ0w4zYC+tDrUFGC/SFvLWRfhysFa2WMTChy7bvvHtJjSGGUtX4wZptH
	 SGv220YM8DikHsE88vo9Al542/tGLp7GqCNT3uYboPkhI4FaSoAN+5RGp3xT6DMQSLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=grhk6jB9;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A34D7606A696
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 06:16:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A34D7606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=grhk6jB9
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-3282db206d3so1254082eec.0
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 22:16:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796364972; x=1796969772; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oi9M5NjE0sVDv5KzMtZ0p8UJQXWZVQ2NuUEwJM15rxM=;
        b=grhk6jB9apDbVvY1dWi3dvoykq+HAbSdWV0ePZpa5koz4wV6OqWPDNCWTmv9I9xDhz
         geo+IBHp1Igcfr7Q6sTL3GzaT/sc3WPqAjtfGM72HMzSW+9FALGs+49J0hcyY+ArFni3
         K4N6Twizha5gC2JdL9a3uK35ICgXz3AZBj0oNS5a2xlFWOPjUT8GY+W8O89HoQLkfPqR
         hQBdZ1R5n6dFkVFG1a3yxbLR4MUJWTR6HVNhDV/jeUu09+r1vZ9o+bQwEPIP5aWsjc9k
         KGl+B5YNQ0teanWMAuIqLjVOxn7yuAMGEJ3PW92j+45Mofd6WhR8JQ26AIcvbed4E+X+
         1Aig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796364972; x=1796969772;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oi9M5NjE0sVDv5KzMtZ0p8UJQXWZVQ2NuUEwJM15rxM=;
        b=IyyBXXNgVZYXBJzC8ZVwKbuBQgc70DkAbU302TPflnpBHZ8jENEBR3j6+d90wJt3h0
         YAqjBGjxO2dZs5gT7ZKi0poceg9yosskN5X6SH8HpbVs59w1Xr8AvxLqHVa5cyPGHo7L
         Nl0wMtu0qOHDBMrsJzDz3j5yyUJpu6putzRXGaW6XY73W4QbKbRm7jHmhCqJpnBFLLH4
         SS1ExiW9G5tfBq6JcgxSr7ezkkyuOzPYoFSqiKJEca6Ftqs9zerl5pZTjVLU5T+Q9lL3
         rreo3QGk5VJS/OkWcRSvWfEtoa7i51nGdY9DPpXA0PV3e9Fj9nQCqqv1vlBGPFT40y3D
         bSYA==
X-Gm-Message-State: APuU4Z/RRuKSsxMIZyQTV1wDLbNJcqC287Y95oy+HSvs6ymGjB38QqfZ
	V7QZSIGudmJI152eZwdW8FqEp7FuL3TZhvfFB/7nZIuiiWyKPiknW93I0S1gHFdcGaI=
X-Gm-Gg: AZFdTZeJY1M6wEVmVn9SXDJoZtDvkV9Xq+GW7vrvTOLD8UhvyAwWs846OJrP+rZfoHG
	7NhwMwPkhzHLlGXTKDZ4ePiEBePPh69On+vFA4SximHyTFbGipzTPHYnyx8RFRrT38OxH4wi8B0
	n/uC8z5607i0CLqy9aHlzdZPyaYu5c6bBFi0zTHZwpOXgVGZyXxEbZ7dcwdHQ5BocKMjRvaE42H
	YW1KSaWQLjAxw3VAUoN9hl8iMZVasFL2tDVSJJRUwIEDaYkhmarNad6nyo2bS9BPo+rdlXD8BP7
	puerQcULcm6GvKTHVkp9s7JLyexO9UmLIyXs8pgi1hE+GJYMKi94nQ7nEkPGV9WDgFMcYSGGrjn
	ycVUzZSJOqdO2Hig4SWhJYoJISakcTOOX67WQLLV5yQXtB1I9xnhM+oEeKJkAf1A+F9+fvCpQdL
	S8SKwIVpAqVeoXE/3JxLpZ05+gsxMHn0w9Zs55us+qEGFAih5b4KqQNNTSaBVhCfWYjJiZH73HN
	VztshqNy0Ez5H2I/Y4rH6vkN0wqBqDmihGSZHsGVtV19MWkDRqDgrOHqdZKAK1quYMaGt7TGe+d
	daMgL4MB6pTUKW86ai3HNGH1eq8=
X-Received: by 2002:a05:7300:33a8:b0:386:cf0c:8482 with SMTP id 5a478bee46e88-387521448d8mr1090161eec.24.1796364971633;
        Thu, 03 Dec 2026 22:16:11 -0800 (PST)
Received: from ubuntu.. ([2405:201:8026:213e:aa98:fff:bbd8:cec5])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb842sm3983109eec.15.2026.12.03.22.16.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 22:16:11 -0800 (PST)
From: mdshahid03@gmail.com
To: netdev@vger.kernel.org
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	Mohammad Shahid <mdshahid03@gmail.com>
Subject: [PATCH] net: cxgb: fix uninitialized variable in mi1_wait_until_ready()
Date: Fri,  4 Dec 2026 11:45:48 +0530
Message-ID: <20261204061548.59242-1-mdshahid03@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: Mohammad Shahid <mdshahid03@gmail.com>

Check the return value of _ti_tpi_read before using the value
read from the MI1 register.

When the TPI read fails, the output variable is not initialized.
Using it to check the MI1 busy bit can result in an uninitialized
value being accessed.

Return immediately when the TPI read fails to avoid accessing the
uninitialized variable.

Fixes: 8199d3a79c22 ("[PATCH] A new 10GB Ethernet Driver by Chelsio Communications")
Signed-off-by: Mohammad Shahid <mdshahid03@gmail.com>
---
 drivers/net/ethernet/chelsio/cxgb/subr.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/chelsio/cxgb/subr.c b/drivers/net/ethernet/chelsio/cxgb/subr.c
index d4488e400bc6..bb42155d273a 100644
--- a/drivers/net/ethernet/chelsio/cxgb/subr.c
+++ b/drivers/net/ethernet/chelsio/cxgb/subr.c
@@ -255,7 +255,9 @@ static int mi1_wait_until_ready(adapter_t *adapter, int mi1_reg)
 	do {
 		u32 val;
 
-		__t1_tpi_read(adapter, mi1_reg, &val);
+		if (__t1_tpi_read(adapter, mi1_reg, &val))
+			return 1;
+
 		busy = val & F_MI1_OP_BUSY;
 		if (busy)
 			udelay(10);
-- 
2.43.0

