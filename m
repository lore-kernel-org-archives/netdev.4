Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797203139;
	b=mUzM1e+lcnNH7TZZ8qauOvVKrovWZLQf2FOpzZs+2zB/WqJkanepzLX5FC8iCTUqw2Yn
	 CTev0mmAyVFYIB2O4EFzLTGUWH8sMC+Zhpff0jUDlt48K/+NiIX+rupgmwDvI6fIEHzua
	 tG6iQcZRvxmXeiOfT8Z2FJeq5eE6UqYP7kfYxmZ5GMJQ+UjgKJ8VByNtf2Dxo7T0LqP1q
	 OlppWIUzMUfYkLrYaUkmQAKN0hCpv5RQkpcu16MqT4Htko/GszIzbJ5GV7YXbsSBf/C3T
	 fK8kDNHc1AgeoksPDnr5XpWjIs4GzjiD2KYTHu/maSTmeA2GzD7sC39jrpKt98l6BNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797203139;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fNzD/fR3FO3iR41P1u9uVq/X5jm2ZZe/n8/SSjdoZTQ=;
	b=Zku8/A3GG++XlOZFH+FCKCte3Z4zejq4EKWHbUJrB5hR5/lCvah+ZrzwgQU/CL5JXAQa
	 TvJMKKX1eVopCjJv4xcCBd8hRT05S9aoYCOCZSgzGKYXvJyYKsutKY8zBUuGGaCBvLxCz
	 c1rABQySb4ntohIlXlvBdglbr8q8Kny8ArJtSJcp67qFPuBoI7k2spAp37N49CqOFg0z7
	 idMp8AQHfrVUjjz4Waye/HwgaZR0GXo/+nGkxypJTfsUXAGqyPLa88kWJsPFZSk8TngY6
	 rp0HceovI2Ffh4tKiVDDTujxBcJxWDbW6LS+vaQ4+LpsuP/NA/UzSd9eES5GA3JF0zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YxwziOFL;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA4BC606A680
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 23:05:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA4BC606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YxwziOFL
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so3392864c88.1
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 15:05:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797203138; x=1797807938; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fNzD/fR3FO3iR41P1u9uVq/X5jm2ZZe/n8/SSjdoZTQ=;
        b=YxwziOFLM04imemtDLvpeNqsAUPtV4wCKvL3y9ifMBikdxFWAooXKgPQLAKStBb94q
         iK5oIEVW88VEG+hotyv5poxEreQHd8sRrH9F32e3fsaG/sjJJcSO3xL8FMUzk3t3n99s
         4gf8q/jUkKPv/L7SZXxS1z/2Dc/C2gwHLZxf7jWHovo1mu/0cyJuQ7IkYpTn6I808+4t
         ma07jjYNpJQKsFOku0ElZrhJb5MCYYPcsZOa/i2G4E8TuTBh+LnVDgXYszIDdJyj3XMW
         67mLZoUvs79rW9ri0ajdo2jLQHXdws/kW4kTRW0sn5NXVAHHe/yA/KeqpKoj/PZQCw8D
         xhSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797203138; x=1797807938;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fNzD/fR3FO3iR41P1u9uVq/X5jm2ZZe/n8/SSjdoZTQ=;
        b=EQsdcdxN65/CUzdfBLBd+hLZny5eM3XpeORwPHRlgzHP0POUBzYbMox+HRFHMU032p
         AVjoErWSCIIhRPTXJdE+LRRZfCciJbKLILA1v/pNyaAdCfAFXLQVGcuZSpxk6+hOh4KN
         LLd2KQaRxRiEuoHXga69sVU49jSSa9kpIRBdajfWr8ODxtiy2mwAJ6t+MLvbjPDy47u/
         OjwkzGGBLeIrOS5L/ylsCEAMZsA22Vgvuqs2Xvvhnn2M+OZ2UPtApLKM9o8oQTzCXT7+
         YDAqyQ/QIrXI/NjWGoCsKeeFdqyLTyrf/4Ga3nvIAVHnGtiHpml3rAKOuOs1MoReOJfy
         pB5A==
X-Gm-Message-State: APuU4Z90mKwdpN6fLx+1duvWqBV2ZdIiBT5YmqJfpHyGURdYXBMlY6en
	1UDzJ91WdgSZIXeMzyDTHI+vDIlyeNxiu+7GhMh4k+Iboe2UjkZ0NJCEza/6AQ==
X-Gm-Gg: AZFdTZekgxIP/3+L2wZXfQ2VVcs1/60QHdq7yyY2HnGy7ZD7SYJ4E6axgucJygsU7l2
	pwYg2QFnFJUcRWIf+D6XyjH8EV4RaKJTe0HNXJwA5YDfnfPiXwzSeKE1WU3D1CWixjI084n87i8
	450gJmLKAI9a/j0Z+T7fUUlvPl1RroSV6Pid0e4H/SGCxJYKeFdsotrZJwHdf2Mv3afxFFMNnx7
	EUD20iRXwCnl+GxUtTvanVVXoUjkyOFAF82NOuieF31tXjZefWVtvIZ87wxg6chcjD/dM8wtfkM
	XEWWIPv8DEN/MXxF4BhnYFappfWUsaRK43BizuRiimalFIkVfU846cUusJCGBI+jJatOVwiPJwa
	h0c0OC4zT11oJKo+P26QgyWBRyvuMYwRZo0dCuQny5o1EMMIUSdhTdTrDv6C1ji+aYKrbPm0R0f
	BTWoxD7MriCzmaQ8W9WI8q/tfts0LudPRI+Sv51V2YaVibxY6YEzzhWxevGAS9+ploJ0HqRtrIC
	TjlXVKACpq7XOqoVRe/bKZnEtUnGVrmEhNjZWNZmBTNVnI7xNJ2/01m8TLVC6dq02Su0jIMJ34r
	fc6We3BK/sGkF/hC0TsO+tlArbwJNXa8gH060EZLQ/GzENYE0LpLuaLuicy61tSilq+e+atKQss
	E6ExfS/wmFSV/xTkyDLBhfjyF7aBzstCpXL/kHKtVj63N5w==
X-Received: by 2002:a05:701a:ccd7:10b0:1b5:7477:ff7d with SMTP id a92af1059eb24-1b62529f197mr3351048c88.15.1797203137783;
        Sun, 13 Dec 2026 15:05:37 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:f1fd:eb00:2fcf:8370])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622149410sm17902188c88.10.2026.12.13.15.05.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 15:05:37 -0800 (PST)
From: Dave Seddon <dave.seddon.ca@gmail.com>
To: netdev@vger.kernel.org
Cc: David Ahern <dsahern@kernel.org>,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH iproute2-next 11/15] ip: l2tp: stop when the tunnel cannot be added
Date: Sun, 13 Dec 2026 15:05:25 -0800
Message-ID: <20261213230529.2107201-12-dave.seddon.ca@gmail.com>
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

"ip l2tp add tunnel session" adds a tunnel and a session in it. When
the tunnel cannot be added the session is added anyway, and its result
is the exit status. With tunnel 1 already there:

  # ip l2tp add tunnel session tunnel_id 1 peer_tunnel_id 1 \
      encap udp local 127.0.0.1 remote 127.0.0.1 \
      udp_sport 5000 udp_dport 6000 session_id 3 peer_session_id 3
  RTNETLINK answers: File exists
  # echo $?
  0

and session 3 is now in the old tunnel. Return when the tunnel cannot
be added.

Signed-off-by: Dave Seddon <dave.seddon.ca@gmail.com>
---
With add_del.t, to follow in a testsuite series, the 2 rows for this
fail before and pass after. Adding a new tunnel and a session in one
command works as before.

 ip/ipl2tp.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/ip/ipl2tp.c b/ip/ipl2tp.c
index 48b2088a..9f5222c9 100644
--- a/ip/ipl2tp.c
+++ b/ip/ipl2tp.c
@@ -773,6 +773,8 @@ static int do_add(int argc, char **argv)
 		}
 
 		ret = create_tunnel(&p);
+		if (ret)
+			return ret;
 	}
 
 	if (p.session) {
-- 
2.56.0

