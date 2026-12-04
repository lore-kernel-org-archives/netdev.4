Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796410129;
	b=lAe1NFZDopfKm6S/U/72kv9okKTkK+miG4E9pWZdGsN6xJuyZJte1taOyl8dezCRrC5H
	 pBXLURGcCYIgrS/tbkFmT8M0t9smQhgrs8XRCGlAHLdec0SLjFPDEUivFbyqjpScbjfxm
	 wVx1xb7CHQI2DqJaPWMq8ggpNiOWF38kX1EOpGQH+YyWJvDrjbQPOVCIw3MTXaSzOdiG/
	 mGN1qj2N9lz/mEZ152bUUCrE7PhDFXTef6ZKwbGLrkbEh36NfOfujl8mEiYahFhOB3Kah
	 Nf46Txf+x0OBobHsYu2QhYvA9GAPZjgEiIxH4glWfG5rQg4sb8NOXV+NhnNI2lZB4yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796410129;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/b9VwRZxocbFG/2EOKNYJDNcjjzwA9GZv9HZLh6DCCQ=;
	b=s0BJR8Qs1RsHjfORe8X6DnTCVq2xUpO2jtixVwBrs0d6+VOXewuBpNdFK6sFglYyDoIY
	 pNopb5SHa8gZ53TA6ftujSFcR+DWVkqvpCZ0sJM7DHBN9rdoZuYyc5wEpcwcQBWC3wSXK
	 OkiiI0CaplL9OHuoXOAeutZi4OnBLBqi8odJ1HESiIwYIdlXfjJDc8VOOR32yE949BJ6V
	 /zIfBl6fA/xlOqJLrFV4A1XECG2Viv+48EWvhVrhlIXPgduDezrZYlLpdwzu6fryMSm+c
	 9SCUkO3lsoERyYTvJ3JL4hNGM69foyAkjVgSqfkIw1/6/aHK8W2Jw6iXTU5dYPXqa3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yavgeVzU;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 858BC606A32C
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 18:48:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 858BC606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yavgeVzU
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso2309027c88.1
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 10:48:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796410128; x=1797014928; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/b9VwRZxocbFG/2EOKNYJDNcjjzwA9GZv9HZLh6DCCQ=;
        b=yavgeVzU0zkx9gATHfHUTMsDeIUGCvfqiYoUPDV4LkJ1c7M0nz28kCBlesa7bBANhA
         Ok8n39xThyBu1PFafYjbf6W6oU7EWad2qSdTBQ420PK28+bGIdsWMVg34PYhvxLHrlwK
         Yas3b8kfO/g/AbwwbE1rpdzwb+KNELtrpTgJmlBZ43kZFt3HI/hi0yL1B2vFCSNZck40
         GNARRQBJ4FmIDoMkSptpg3O5vzZcVwmgzoMdNS5LpEL487CcS3Napgn/99S5gwh5Ruvz
         dsMOI3bfGsx5doBoWGFyNRa9aGUHz/cUZimg7EyS48CQu5Pm/AbrnSnsi2su2S9pszlV
         umew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796410128; x=1797014928;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/b9VwRZxocbFG/2EOKNYJDNcjjzwA9GZv9HZLh6DCCQ=;
        b=ibzJVsrynEujfg9Mt3qXlt5yGEA0H+N8IBg4uPbESzlBco8r5LpGgV7Ueh027+6r5k
         /0oDN98QxXr8Me1lsmz6I7ygW1+upIK620Yl1sXrdueZXY6enW/zJwTobR/GFC3KzSU+
         TYMrvy+r7jYCwyD57oAXYxBfyfBP6aJzP9YsvvkY/5U/ZV0bJkqa/BWHby6N35gSy8Lz
         5NVKwps6xdswEvfB2dymx6zSsVIlQc7UKTnxzzPF6jvoLhp2kda+Q5tu2joppZZORd3l
         S594XPRra9uOc7edqy6iRdE2pSgOYFyiZ/fPNfAloMzFlmvw9EIROlRhmg+zcDqKoNbN
         KfpQ==
X-Forwarded-Encrypted: i=1; AL+hErGk/WF1PdgHDYDUb71bqgzmtf04Z29HsgcyqrBXxLMWaZ+7b8EXfVhZQ+Ri9xQliIZrC30YxNk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/dwFBsBI3FXwUXZfqpK36YWN3PUd6XwdQonj5ch2zHpWe1lQCw
	kjXM8PX+f5rFcwnJuY6NCdiTrKvC5Sb4S1Gy/cavJloUMM7HuE5p3ZMc
X-Gm-Gg: AZFdTZfr4B2CeOmdqEo9/1ztUdwZytngnyLaCnX387b3JuDHg9YCIBVWitvznM7o60m
	0WjtzsBHL+HMlKxvaeqsCyFN4t+fcrB2CyflQ4FGZCJdnczwC1mFg/GrIPXeHxiRIxXx/ukjWCh
	+A7NaibDlXanipm+biGU2/t0fj5cHqZpXEVwyhtePTSOJRkkQLc4VJtpDurhbiudj94JSzrumX9
	J73Ro8UfZGQPTjlhDI8jXO7RNN/eNbjfwcYMNeZI8vL4IscGF2vRrwbTKbdtxjvU82fumHXgjLf
	ZVyegCo6424Ucp6m7Wtf7XCYFDIkidjGoqGHG78h7IQREy009UowXhl4CUkMe1YY6WAtCnSJCB5
	xuqXm+PT91mSKKyjeW0g0P2Yp38TOfd/jXKzCaZtJLhEvRKS5ZPh+SUrLpxqYnfv1xHiJf7Ux6Y
	4WHrl4WmFOD5duIwqOXNooUtqJ+oQzO6KNmB9tSVPRTjYn3S9+MnD5ZfSGB64mQz16hm+jtaL3g
	44aLP5e/UoB8FEIPsg4tAUNI8AXUKy3JAMCOzodi2Bbgpim/Hnpx+Imy3rujsRBRbF0RDZO89V9
	itiPXD7sRt1E7UplHXCDM5U2fQG68daozuQLzAWVsMtN6AUO5Z1sRfT2U1D4w+V/5uU=
X-Received: by 2002:a05:7022:b1e2:10b0:1b4:fa58:9d8 with SMTP id a92af1059eb24-1b5d70e3712mr2535127c88.20.1796410128433;
        Fri, 04 Dec 2026 10:48:48 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6323d8esm10166434c88.0.2026.12.04.10.48.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:48:47 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Simon Horman <horms@kernel.org>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Praneeth Balasubramanian <praneethb2002@gmail.com>
Subject: [PATCH net 0/2] ipmr, ip6mr: Take mrt_lock when filling the output list of a new MFC entry
Date: Fri,  4 Dec 2026 10:48:39 -0800
Message-Id: <20261204184841.1686426-1-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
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

ipmr_update_thresholds() and ip6mr_update_thresholds() read the VIF/MIF
table and are documented to run under mrt_lock. Both MFC add functions
take the lock for an existing entry but not for a new one. That was fine
while MFC and VIF/MIF updates were all serialized by RTNL. The MFC paths
now use dedicated mutexes: IPv4 rtnetlink since commit bddafc06ca5e
("ipmr: Don't hold RTNL for ipmr_rtm_route().") and IPv6 setsockopt
since commit a4c98421720a ("ip6mr: Replace RTNL with a dedicated mutex
for MFC."). So a new entry can be filled from a table that changes
during the scan.

Patch 1 fixes IPv4 and patch 2 IPv6. They are split because the Fixes
commits landed in different releases (v7.1 and v7.2).

Found by a static analysis tool (Clang context analysis on the locking
rule in the comment); the IPv6 twin was then found by inspection. Not
triggered; build-tested only.

Praneeth Balasubramanian (2):
  ipmr: Take mrt_lock when filling the output list of a new MFC entry
  ip6mr: Take mrt_lock when filling the output list of a new MFC entry

 net/ipv4/ipmr.c  | 2 ++
 net/ipv6/ip6mr.c | 2 ++
 2 files changed, 4 insertions(+)

-- 
2.25.1

