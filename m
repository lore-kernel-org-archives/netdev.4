Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796280018;
	b=KE1pkJZAHV42WfpUVZwK4d4xhZn05st3aiMwiO5v6S02imjLLEUihGk8obYfuO0bShnT
	 EIy4bYZMitVFBZLYPxKZZ4aGHon4bRRhQBwBbhxehR1GSsGcBMa/b4PfdjqpUOmsJqixu
	 Sobw9O4ib2KJ+hMs8h5fz5YFxn7Dqh9FIN8z3qB+m7diAZJS9gtyMZocDjQCZLjBJwKNZ
	 ssZF1Ybn1vKdbd/AjWkkqLDoa50YkAcEGXptcIx7x8+jlDgTzIjdO1USJg6OPjV13Jh4f
	 tRkc6LrTyDM0SEz3pzIM1DTuuB2UHY8VbsiUJ3XjoIw6IByb9pA1pRjf7SCDYacce/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796280018;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QQ1Ys1Vw3CoV36tAaZRCm7q0tI3nR21v0PDfpyyIOCo=;
	b=OACCR32JZvk8IlLLw0U5PyHjnea6aR7dnFXvbGWQ5prXfc1+T+x5qU439Pi3NakfEBbx
	 aqnzWxikPtbpD7vQQvhfAUGQcL3zM3Otvfx/BHXQRWjvrLWSRlgYBE/nLrNn81Dx5i3Gf
	 8YP/Q3GNqHuBoHjs9Bqq9nA2aiwYw0Ek6xnKTRfw91BA2jXRweUVYWX2Ve6qw2iyAgxdG
	 o3VaveDbiGfA+McE5/V+zAkmDR/4+QBS8Lr9gdKypKeClQizpbUdYpmxLAujPdfwmEI34
	 NOkceFQkwDryAwv6d5oESHvZOKCgW94FWWcor4lcMgZsHB/20BWf3d3Z4TLLeLCISqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O5o3buxj;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B8E3606A330
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 06:40:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B8E3606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O5o3buxj
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-386cf1041cdso15614690eec.0
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 22:40:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796280017; x=1796884817; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QQ1Ys1Vw3CoV36tAaZRCm7q0tI3nR21v0PDfpyyIOCo=;
        b=O5o3buxj6UljmxBBcT4lY6c9q8MCOYvSzXTsnIEbCkyqavim18WzPt80nqidlnvMx+
         gzufsgaG/V/UdPeHYefYLI5QPHtBGw9+XRxeBV4NbmPyUhi9IAE8amEefj+79QizU/OK
         52ah67zQjt/LM4laFBvdRm15L1xn+03xY+k6NEzam4CxXnYjRD5N2VacDjzlW7A4JXjG
         CEIBA+NIQHIBOxlL4l+ctMUKTurxojsZh/IJQ7w6W8PvUJDvwznQokDEW2iSQQjjUpqp
         Vu7oSyzdrEcNYyJByHtJiXZZTGJqFcvTOACJMfc6sOnZjgme+PqXRubGqeKQYjFfjKuG
         iqRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796280017; x=1796884817;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QQ1Ys1Vw3CoV36tAaZRCm7q0tI3nR21v0PDfpyyIOCo=;
        b=H1hHqbCTGyqHxBEA9GVOW7g3Kkofylxwlg1K0QoNkylvJxId5mAZ1ZVYvL1t0FEx28
         WGX3xoth2tDIyq9/CIfh3caFcTGxpzqcCiww4MbX/7qdHD+lMBgl4mx8ScD1Gvapj43Z
         /f5MKEgk4AU9YMhKfFlmsxVmnR4s5//GaHzyJgQRKULjXH9Ma4CJ/PF+GtSYEbUcMg39
         xcIkS3dT25iwDbd5THl9uFXWuib55YGEJKLSyLtAphyjUvrLxQbocjQq/AfzU2L2gk8Q
         7Fr2Wi1KMFazkdwZGFdhOJqJCLVKr6vSkmP8+8X/mCPjE22Bkz/JYZ4txTcsHi7sRm96
         TaBQ==
X-Gm-Message-State: APuU4Z8Xy5Iu1xZeyap/4AotfH+II4GRhjpK3RsrKFdu3F6xn6p5zTC+
	pLy4D/+X5Prf+5k2JhchYYBZafH9dw888XkIoIThqNAnHKR6qk/wl9arv1desQ==
X-Gm-Gg: AZFdTZc/s6dfXI5ihsqTVKbLqQ6q2YbZJ3+W7eULlaxrY7axUQYYH08lX5Nz9O9dSlP
	ewRhsPwIlNO25gvHNHnhACpVJ4W1knjjGAn3oMTxN+sycgbeTw/B3pgorb/lvjwpPlMT0tOFSLV
	iH7PKVjIUrqc6LaVyAL5PabOPVskHUnfKVPPaa+49YDHq40/y2ra64cD40NgkeJjykScN8NmqRe
	q96dWa0MEDab53aknO6OY+nJypK9rh841EClm4TyoXrAsqJL7TONPxJwy4p8IxqnRq48dMR1eWx
	N9WNTQk3TR9z7vx5aTQRxvLUDYihhf9nNIZngeeD1yzyChiQIUovc9nJZZJrGRKXQdgudhcbkQG
	w/zB2dtNWMfFl6h2pQnBQuRB+yx8nUaIDCz0ZpPv48QS0ySvafj3kUVv1CPrP6Q7nL88h5SzUJY
	1y1U/eqeeeHujKuSuh4KZ2qcf4SOkv+1ixg2/6EH4UwQa2UEzXK9p19wg0+b+Sg5gpK6QV1OgIV
	L/UMiHDHrWsEPjFEyi7ne6UJmuzUhy8gFe8laF0BJiLxYpEM/zjiLkeXbQpH7vf7AHre4dMEcey
	q7OQDN8xeUa8T6n7sKXFkUM8o5pzW82JyanqoRQ3kG3/YARXlsHVUP0oqalfZahAPLwP0JxvTpq
	O6jYk2e1R8jAg3m9faQh+0fmGVaElPBnoxX85WK/qQo/n
X-Received: by 2002:a05:7301:2108:b0:386:b99:8ff9 with SMTP id 5a478bee46e88-3860b999354mr38159463eec.40.1796280016740;
        Wed, 02 Dec 2026 22:40:16 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:96f2:cc7b:ccf:89d0])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd40c5sm154823913eec.10.2026.12.02.22.40.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 22:40:16 -0800 (PST)
From: Dave Seddon <dave.seddon.ca@gmail.com>
To: netdev@vger.kernel.org
Cc: Dave Seddon <dave.seddon.ca@gmail.com>,
	Stephen Hemminger <stephen@networkplumber.org>,
	David Ahern <dsahern@kernel.org>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Eric Dumazet <edumazet@kernel.org>
Subject: [PATCH iproute2 1/5] lib: get_rate64: reject overflow and NaN
Date: Wed,  2 Dec 2026 22:40:10 -0800
Message-ID: <20261203064014.2272012-2-dave.seddon.ca@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261203064014.2272012-1-dave.seddon.ca@gmail.com>
References: <20261203064014.2272012-1-dave.seddon.ca@gmail.com>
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

Check that the rate fits in 64 bits before converting it to an integer.
Without the check

  # tc qdisc add dev lo root tbf rate nan burst 10k limit 10k

is accepted and installs "rate 0bit".

ULLONG_MAX rounds to 2^64 as a double, so reject equality as well. The
explicit cast avoids clang's conversion warning.

Fixes: 8334bb325d51 ("htb: support 64bit rates")
Signed-off-by: Dave Seddon <dave.seddon.ca@gmail.com>
---
 lib/utils_math.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/lib/utils_math.c b/lib/utils_math.c
index 4b0ac266..d082a391 100644
--- a/lib/utils_math.c
+++ b/lib/utils_math.c
@@ -97,6 +97,9 @@ int get_rate64(__u64 *rate, const char *str)
 		return -1; /* unknown suffix */
 
 	bps /= 8; /* -> bytes per second */
+	if (isnan(bps) || bps >= (double)ULLONG_MAX)
+		return -1;
+
 	*rate = bps;
 	return 0;
 }
-- 
2.56.0

