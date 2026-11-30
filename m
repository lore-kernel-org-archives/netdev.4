Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796060771;
	b=cOdy8ifk0gm0i+cgl8+wShR0SqL/+EilyGEjWVbXpzsNwZiwR7/FA/EVP+2dlomDNKrM
	 9qtmKZrGVFl226Lv6EQ9eADy2aSU5NSbGHaNU/3sC8rk1o9fPgKGiX+i5LAxuz7ujseCX
	 53TfcgOnv6gpWCAbDS4+Y0M9meeJwfTtb2tFz5zZTJlJNIVAUqRJEpoLwJunJcd2H1i9U
	 uR6C7r0Vq/ttC5D2QTkqJLEkBE3Ukbr2sWlttSvYlyCcSTNIGahIpUcKtNMCDU3iX4Uof
	 RNesLOl2+c4kXWlZtqwKp1w8uNsmnBZwOVTezK41hg2iQXN2be8LNXyb7O4goUWxYqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796060771;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=2insCDfeOqEO9Bp1f3Tp6ntUMD1QDCPKoWnOPAgUNCQ=;
	b=P5ToA3u3lt4xuph5Tfb1O2iQqVv9br9K2gGJIVrSdaTa7JbzoWYZhZt0pXWmnkumNm2u
	 eHg68DVnB+AjApZqReWXaqgtsAkJ/2ZQkt2E+IzlP4AWkP7349Qphv/PgxkUc7yjzXNsg
	 xrdQLm4WJwEVH644QzQjexPTHENaL9t/W2ovqJRWqLOFMajtTaIb5ZHvLmwkXgtvgDB0i
	 V+wm4NpS2lCZIs4NMTYg+qs87Hqu0nd6GnOTzAuXlQvdGYGBy8vuhTgqE1Xok3N+8ghAZ
	 rNuAikq4uxA60Mp7QgRDi1MeNf86Q52G+6eRgjNP0sogz1prbWyiYFcy9Go7xJDNWNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LuHaeCxB;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62E76606A32C
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 17:46:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62E76606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LuHaeCxB
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-3831d564bcfso3745929eec.1
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 09:46:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796060770; x=1796665570; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2insCDfeOqEO9Bp1f3Tp6ntUMD1QDCPKoWnOPAgUNCQ=;
        b=LuHaeCxBDYcFGMulBwVK/szswYjEto/F0et9gjswj4yool9oYUDFcIV2kmZSJVZinM
         mqngbf9UxnxGvX39R1fTvmflem9DG86oTIgFNbaf6+7sTstWLVL3DNWyPbOFyun6i6eG
         Ig05SyfrYHI9WohS6F9CDGAEC4tOG9z0kNNg8gnRbf84YoBoBb1nc51VaPHyCvu0mkLi
         9c1iXhY8nnHTBp8X0OQ+Fz9HYvELtD1VxF8NTIRCVAb69WN1ENt5oQySmVLNEAgEq74C
         SB0uSsPvzwbrE/5DN7D97V3JZjhVqv7BfSABVgQV8BBCZd6cm6cb/CqUiW6XpQs80xIx
         dg/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796060770; x=1796665570;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2insCDfeOqEO9Bp1f3Tp6ntUMD1QDCPKoWnOPAgUNCQ=;
        b=A/heSdJpFT7F1nE2DIi09hldZFcNdTsmT6iFKSwIssF+CuA7VO+eKvnT1WTib2C1XY
         QbVSkYvQ9KNe4H7YxUkn74aOKUsqE3Y6c6WL9YjEmKbabh7FcbLSkfYJWe+TnSefKk09
         ELQAVIL1dM20758jFiPFUavXQMG9jfqh7co9pymLI5la32q1m4sMJaibcFQu+vN3IcRn
         f+XEKFM4y01EdVMt9xE7q9ImQKUpVTd4Ak0Xz9WU8/txMXBDHt6itcBAOsJBsyaucO/5
         05HUHUN5B5x8W3dZ5RizkhzW0UMV4tcj9nwex77Cak2sCB2JwzXfdWO1tJiMIkgmXIaI
         N6wQ==
X-Gm-Message-State: APuU4Z+WbZy/TofyvAGdHd+J/LS3b/GMgh//C0QTLdIJwAqboEEklFpM
	CeQh6wkFwIpX1dDxGwdYdN6G5Lz7LLNRoTKYlndjv6FQPvP8TS07bAPZ07yV++khwj4=
X-Gm-Gg: AZFdTZeh+pXMWeVbgJVCNcAE2xFipVqwQx7b6fP6vN9CXYpGbjL+270MhNxxOHAuGiL
	vptxS6zQ0EP1a+ON7GSjOw9aTuoJoI3a2urV/1QN0Ooa76+qgrVTj45bB4O0L4NenYAGhjGs6nP
	CBWwI/QA9CeexoLwiwhu4nMcAeRIcKzJ9MWpRD9/vn+E93Mk3kG7ISzShDzDGpvrdX7A2wNsBvu
	buku6cUnh+SqAXWil+9fuLFJ2db7xo35VTlapbzvD59eIRBv1H0vXudEFbiNb9Jee4z1mzBerij
	FMxLMaobavwj6bg9+uW1CBp14CDsbf1rCx2L4yHFKMaHployGojcO0KszG5Ai7CW1BoBARHDeGy
	tQDMstbtF1XuiinMAt7KXkHuVkvVsG35J0+dWJu+lzY+HR/r/pVDmtOz6yVHN6bPO0Du/NKJdbu
	npl6CHLWlternaMeRdXeCYHBfqw8eX1NwOLKFwJ1CVVSnxdchzKByCxbAHumpzON2SImYgZyJwi
	E2LZEDF/BJaeLT5hsrkJIkjNxPFG5bxhHpMNU0gtv3L+jdx7YlQF+tLBDUIAdPpM7ETWuN6H38z
	AJpJqgsNPu/KMGWj
X-Received: by 2002:a05:7301:6083:b0:386:a01f:a36b with SMTP id 5a478bee46e88-386a01fa8d8mr42471322eec.35.1796060770428;
        Mon, 30 Nov 2026 09:46:10 -0800 (PST)
Received: from localhost ([2a03:2880:9ff:41::])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567daaf70sm101986580eec.28.2026.11.30.09.46.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 09:46:09 -0800 (PST)
From: Stanislav Fomichev <sdf.kernel@gmail.com>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	edumazet@kernel.org,
	shuah@kernel.org,
	sdf@fomichev.me,
	bjorn@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH net-next v2 0/4] selftests: replace iperf with kperf and add RR
Date: Mon, 30 Nov 2026 09:46:05 -0800
Message-ID: <20261130174609.314114-1-sdf.kernel@gmail.com>
X-Mailer: git-send-email 2.53.1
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

From: Stanislav Fomichev <sdf@fomichev.me>

Recently added iperf throughput runs (918696-924166) have not been stable:

  ktap-metric-json: {"goal":"higher","name":"throughput","value":99.60508305201279}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":90.65816851430006}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":92.02795621872379}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":98.78863365714747}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":103.38157195808748}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":93.64137239021106}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":101.73578035463773}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":78.15304223077422}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":103.79536587818043}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":91.48843017237692}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":75.27885187718259}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":103.5323033205535}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":92.04284599832805}

Compared to kperf devmem:

  ktap-metric-json: {"goal":"higher","name":"throughput","value":185.588}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":185.63}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":185.606}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":185.594}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":185.54}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":185.594}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":185.552}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":185.561}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":185.616}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":185.63}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":185.532}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":185.62}

This is most likely due to --pin-off we are doing with kperf. So replace
iperf with kperf (add regular and zerocopy variants).

At the same time, add closed loop RR stats to estimate the amount PPS
we can take (so I can follow up with open loop RR).

v2:
- fix the ruff UP045 warnings (Willem)
- (trying to) send with matching From and Signed-off-by addresses (Willem)
- say that the first value kperf reports for each metric is kept, rather
  than the values of the first flow (Sashiko)

Stanislav Fomichev (4):
  selftests: drv-net: kperf: support request-response tests
  selftests: drv-net: add a closed-loop request-response test
  selftests: drv-net: add a kperf stream test
  selftests: drv-net: remove the iperf performance test

 .../selftests/drivers/net/lib/py/kperf.py     | 33 ++++++++++++-
 .../selftests/drivers/net/perf/Makefile       |  3 +-
 .../selftests/drivers/net/perf/iperf.py       | 23 ---------
 .../testing/selftests/drivers/net/perf/rr.py  | 47 +++++++++++++++++++
 .../selftests/drivers/net/perf/stream.py      | 40 ++++++++++++++++
 5 files changed, 120 insertions(+), 26 deletions(-)
 delete mode 100755 tools/testing/selftests/drivers/net/perf/iperf.py
 create mode 100755 tools/testing/selftests/drivers/net/perf/rr.py
 create mode 100755 tools/testing/selftests/drivers/net/perf/stream.py

-- 
2.53.1-Meta

