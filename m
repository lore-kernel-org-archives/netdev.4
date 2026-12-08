Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758128;
	b=I8cCCc9SEKmOhmT6jbux/cKOu1xvZWifAoAiH2b2OON5Js93rcjjkMk95TcAlyKvWHpY
	 u1E8KicYyfEyxv5fZ8ZtA/HlSK+wgwVt5HuCF1mhe8Nufg+QPOgexntolPokOlq1G4Xkt
	 ykZXLk69sTYyGRoaDUuWXdrlzRB4nowoqXghkceuRrtUqKCNLyRTZJI30PotrocZSdL3O
	 i9owSg2uiBF3rnf2GZ2YOvxYdSc1D8FquVxn1R+uS+LLnGKHG+SNJyhucR6kF/roz37VJ
	 Y3BcR+sTG0wB16/+2NxTUu694i5/AO+FNpToEvQISbxm4xXxkEN0G08VqJAPhtHis6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758128;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IEOGIrgGE1d4U2SwtWoXvPWROjUj+zm8tqhT5Gggv9o=;
	b=iEqWRRqKty0xcG/YzffB7qJeC0VK4Oc0tWcvgaAJn5IY3fxRAsfpSVeDwHHVcWYibndK
	 6aftq2+Z8mysleFps4waO3ScgetdhFkP8+eO/GDVEli0UvtDTpP751jtQ7Hc+W/9/VT7n
	 D12xsSBqTxhCQvbdomMvLhm9yc5NwkUY401r+MWElA/0P8cHUMHKni+TATefFeLK233Fs
	 cQM4e/cAIaUARXxdFqhJMIxBUKnMSW/p9Gk9GESnovKB0I2tVb0iEOY/mFScdBtmxL7cS
	 wp+OdOgFXiKrbJOH7BA3E7RdKLyYrcwotQnclbi1h7kEpQeODvVkzZ86XvPYbhFRdmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dama.to;
	spf=none smtp.mailfrom=dama.to;
	dkim=pass header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=D6tsnxqR;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0112606A339
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 19:28:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0112606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dama.to
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=dama.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=D6tsnxqR
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b532f8a51eso98654a91.1
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 11:28:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dama-to.20260707.gappssmtp.com; s=20260707; t=1796758127; x=1797362927; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IEOGIrgGE1d4U2SwtWoXvPWROjUj+zm8tqhT5Gggv9o=;
        b=D6tsnxqRmI/eEx5VkoKJkX+6omULi3uQyfpmH7Cljdx59iH8t/vShFOEArrVcqjwjY
         22oPGjF4KmFRRWI6u0rxus3oBidE1F/VpMPpQeoi9lwxNqyJD1wXCjZDKZOz1TkH2yPu
         8V1O7vHpWzWvKoqY1tau548XZ6AyoQ5N6hvUWUr2s9lO0DfkNs3PA+JOjECtjDO6L6Uj
         wHrcm9whca9paXTo1KnimTbwvpypGeoHn/vMxp32sP6JyCpL5W7B05PT9U3WXtoWP7Gn
         HjJEYpdFgCGGCnnwmyzY8waWAlj5DSXiJJBGnCe0NSlWmjPWl7sack6crrhsqRYGABP5
         0Udg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796758127; x=1797362927;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IEOGIrgGE1d4U2SwtWoXvPWROjUj+zm8tqhT5Gggv9o=;
        b=xxcFjEfm0CS2VY0dSJJMb1ivM6b1AYU0IXN7ej65GMDXjaZ03ujdKF9O1RPriemE/W
         tJD937oY75hI3wxUVBqzjiYYVqXJJpqqae8Cd0coo8J2yb0z5MtHBQISgjFMvu/JO8sU
         JrXltXXpec7zv0kLdHBxZWBsJvVA9gvD2vhheQwbbEKr2o3EYcC4neQIfyg0Di5edqS+
         rsuZVm0eOsl2KmMh+anEmPCwu37ohRSyJ+9Q7ytcu7rEVX0pKMXzh54hbOGmRycuVJGc
         kRPU/J7wFVnimgd3Ea/X9UlXlU38blHq2oCntn44BXtjZW0e3f0RFkL5nmNeK31YLJZr
         gblA==
X-Gm-Message-State: AB4q+uG9ga3JOCQB7l4tYqV2mQQpSam4CNz/xLPrXkgep57Dyjvw8E3t
	VOh8OaQMw5+appVZT17B4sv43jOls7B+SFAE8o8iG1QCSieo50xZglmk7QuENjNLCXKIK5WAnSN
	ACedh
X-Gm-Gg: AZFdTZdtQz1LYFo8jbHHtWMtNrXZEMAQ5gT4RWujPtB83tP/yFpfAjtDJ62VC9pV58i
	rPEGvBNR/3HsKOb9Sr1j2H3HJVSb25y5+jx8aBHvwHHRSBBnSu8JiWeHH2GWqEO2/sJKnPhyFDR
	5t3BGNewcdVDAjNx/1i1xS2QKnIMYwiP1me7d0zYAfFvKtsQEEmBGYoksni8NH+WiofT+yfUQW3
	C5xFG6aiwUqimjhBedKtamSaSNu1MetHSrvif+QA3RrGVenZekvuL2JhBIr8iqBGW8S0IS4taX4
	YHV4Rskbk52pPt/uu8WK7CGeFj0ydZ6Eq5EBggIDHB/RGb+ZD9UykAZOF9W6c7iiiwrd3GPB56g
	Gkgel1qgJrFycd6VoYCjrjsfA/so19LKtZebtu+0oHjJZ3jKLsenCgUYCm9MgPjTiieWMxyDLx/
	8el+CuYZKO7kG89X7rTXV+84Hg8LzOp1oOHqkCuXLpD2VT5VPv/6Qh3wtI0JRrEr1Eallwedgt4
	yl29lx2BNYlcAnqeoY9quKVrqbnYOKFy94QVh83MiqIbJRoLO9htcc8bY5KSbYsP2kuMznH2MQR
	oz9ClaZH5ExgBZTeuVyk3e+axeTgrIehGxSi2U/NgFo=
X-Received: by 2002:a17:90b:3c81:b0:3b0:9941:8d42 with SMTP id 98e67ed59e1d1-3b86f6db0d4mr552490a91.33.1796758127172;
        Tue, 08 Dec 2026 11:28:47 -0800 (PST)
Received: from localhost ([2a03:2880:2ff:54::])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8708d1e90sm436952a91.10.2026.12.08.11.28.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:28:46 -0800 (PST)
From: Joe Damato <joe@dama.to>
To: netdev@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Shuah Khan <shuah@kernel.org>
Cc: Breno Leitao <leitao@debian.org>,
	Matthieu Baerts <matttbe@kernel.org>,
	Joe Damato <joe@dama.to>,
	linux-kselftest@vger.kernel.org
Subject: [PATCH net-next 1/2] selftests: drv-net: netpoll_basic: report the number of polls
Date: Tue,  8 Dec 2026 11:28:37 -0800
Message-ID: <20261208192840.2808568-2-joe@dama.to>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261208192840.2808568-1-joe@dama.to>
References: <20261208192840.2808568-1-joe@dama.to>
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

Print how many times netpoll_poll_dev() was called, to show how much
the test exercised the driver's netpoll path.

Signed-off-by: Joe Damato <joe@dama.to>
---
 tools/testing/selftests/drivers/net/netpoll_basic.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/testing/selftests/drivers/net/netpoll_basic.py b/tools/testing/selftests/drivers/net/netpoll_basic.py
index a4dc68c828cf..331cdf46edca 100755
--- a/tools/testing/selftests/drivers/net/netpoll_basic.py
+++ b/tools/testing/selftests/drivers/net/netpoll_basic.py
@@ -290,7 +290,7 @@ def do_netpoll_flush_monitored(cfg: NetDrvEpEnv, ifname: str, target_name: str)
     do_netpoll_flush(cfg, ifname, target_name)
 
     if bpftrace_any_hit(join=True):
-        ksft_pr("netpoll_poll_dev() was called. Success")
+        ksft_pr(f"netpoll_poll_dev() was called {MAPS['hits']} times")
         return
 
     raise KsftXfailEx("netpoll_poll_dev() was not called during the test...")
-- 
2.53.1-Meta

