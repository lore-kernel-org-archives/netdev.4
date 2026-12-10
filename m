Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796862950;
	b=xGoiXluKtOj8v8LRedfJsSHmmau7sfJ6M2iq5OovkD02LKZvdKBNFY+2qaw43IaQ4D8S
	 P0Qz8jBFcBBKvCq9AaL2sgbv6K+Fe7bKxQ2mhpPy2ppWfnO/+lFyjIKskjEhNoQ6gJGoi
	 23Pa3Ll+qIm3RbkFsEZGQkmJajSMcAVNsslquz/1/JHWbza2xw2TQ2MsQxgzoYAlThap+
	 +vIdKOcNisyRp0jO6hT0jHNjIy2U4CpaFdQ5AfYhU4VmLByXtPyNPi7NkW6N95v3GjczO
	 /09oIAlt1sYXu6tGB6DGJ1LW9CNJuH/4jhIOVdm4nbGFUZkm1jD9YRWwu+5AOodxc0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796862950;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0fL6YvGXzbM0jdyND+VGfMuxaV4Y4Qv1fWWAwRxut1Y=;
	b=FTKXqXiZtMd7opN/N8m1U8Mnr/GgPC4CkrIUPwW0NZwhss8ISECBYf0AsiAFUHwGm8xT
	 cfBlqyOSs0DaIu+FAMwAQDR2p7sgQzwGnhGVEQJfd47uEywXPsxELkV0CmGpGvPOtqf9f
	 GpM6+2oOfHZ9XDT9TvjP6j5WJRaE+7jhc1ubz4Ydp9E0tU8d0Hfno9U791+exzd/L56TI
	 KxbrHiSeya2Yi/wLqhwXJRHIv254RFtvQoxFbkj+vthuyDN7adqHQejohQmzIEaeyRxfL
	 z0C3jCnZFDRszAf3bTdlhz+QzXeKsGkjCmlFbdW1B1lQKdu8P/mJcoH338lrhZUfORQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dama.to;
	spf=none smtp.mailfrom=dama.to;
	dkim=pass header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="ma2MscH/";
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15553606A336
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 00:35:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15553606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dama.to
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=dama.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ma2MscH/
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-cdece95eca4so687578a12.1
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 16:35:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dama-to.20260707.gappssmtp.com; s=20260707; t=1796862949; x=1797467749; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0fL6YvGXzbM0jdyND+VGfMuxaV4Y4Qv1fWWAwRxut1Y=;
        b=ma2MscH/71cIBD4OP3LikpL3y+/CoypnBzZPTgk4YdnjsgsEDCLcdSmP4L3r9ALMlR
         6GOBnMkENXRR09ZXSoEinmq/5xCXDNTAtpLlo/twxUVmlT2FO1suC9K1diG9ly0SUix1
         dAkGYGx8d23c238Md5tdrTt+wuD95nxPLR1zDIXGh3CObk5tQcwhrSCyyaq2scQ8c2Ju
         Fu0Ma6upwiGtInNCd8owuz8Qo+Jz4Xx+2lrVAQ33RjEnkP+0hp7MH/t8sIntaN1bNdnp
         9zs2lPwDpu/sqYdC2nBlvoj8pJRFBt0YTXTpdEzWdNoBpzZeI9Zsr3dq+zPyDTcfgHMb
         P7rA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796862949; x=1797467749;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0fL6YvGXzbM0jdyND+VGfMuxaV4Y4Qv1fWWAwRxut1Y=;
        b=2rG/0XqHIqnJP/ZiZtWQyFqkbxBlD7XcYNjjWUrSfSwxTxYTnm0WU2Wt9vmBFrXAu2
         LCU1ZB0jhsnevbKHUDYwqDWMDke9s4W8KzK+RwqFgmneNLA75BbF+5446ABx9aVfPcoq
         zjcIAUsJ1EnyUuBC0VTytCSQn+FryyK4cGwec1WIsLZLTyRxUX1jiuIrgX0TS8qjz2TQ
         yU6+zP2UeFr+vEGkmA140BjzjlSr3u8YSWdzKUNGMgRDwAsdn7yqp1CU2zRzT51c8ZS1
         CE6j35gr/AdKvjSS8iTK6Xnoj02/CNTC7sGVdNZJ4WJOWS15Cu+WifepxDihJiWxnKb4
         p+2g==
X-Gm-Message-State: AB4q+uEWms2IPxp38BKLZeAv+Ehrzsa0ZYFVGCT26/6Wuah0Sj9PVgqA
	XnyumLUmCcrB+L4uQ/KUX4rAREYrxVqBZkU2B4c2GvlZ1PzlHiW47YVM4AOJdpw0nMEg4kDmQ6j
	hMFSTw5c=
X-Gm-Gg: AZFdTZc+fyp1Rpl5/J03pM33PLBx7Kicm3Wu8Y3EeMnfWWeupx7s9HhJ1ktpmK9ITGn
	u4aGla+GlwEW81effNyhIbf26RwDm4i/MFNMQpkAdAG9gLZwx1N+m27+g0j0pR3yoc8iY3KyDx8
	35hmL8PU6dN4hg8ZlnnSWXzMtqKSsmKnItbeN6pKfTKIGQyrFv//LiJ+M/yrJ7HV5yPI9FnlWjE
	CFTuvZYLBznvF6H1COfTGLUInp8PIPdAD2QGCpiaw3AQE66dsi2v95Kd0usXOKNuCa1jrzQT2Zv
	9mwsBN9Sn03aJujMff2IsuqoIf8mW82AYaZFIXN4KSS9W69lrt1aKHjNjI1l2n0uoGGJXRfbDPZ
	vZlMp667un5BizUPmMexGKQ4IeEKs1NpmZEuA8jfxt+5oqU2i7r0SMQ2vSlAiKz4Mx8zXHfJ+Tu
	WffONAskDYjB7QXU/lzYtmld1HKpuueHnnzyiNMwr9/YkNF1o3H5ddrAsWJXF4e3Q6DwZsTUQT+
	nunL7bM7KGQlghFPIMO11HHRSuF/sNmAmoG9tXKFE9GoUarw/xm2vPO6zOJr+J2u9TWEyCtvYIM
	APqTkja7giUFgVogKLXmGoO2WB9GTjmjInokwApdn4WxmeXUGzbzVMn122ipickC
X-Received: by 2002:a17:90b:1344:b0:3b5:35eb:5e85 with SMTP id 98e67ed59e1d1-3b86f3861dbmr4616547a91.2.1796862949383;
        Wed, 09 Dec 2026 16:35:49 -0800 (PST)
Received: from localhost ([2a03:2880:2ff:53::])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d44d02csm1331678a91.14.2026.12.09.16.35.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:35:48 -0800 (PST)
From: Joe Damato <joe@dama.to>
To: netdev@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Shuah Khan <shuah@kernel.org>
Cc: Breno Leitao <leitao@debian.org>,
	Matthieu Baerts <matttbe@kernel.org>,
	Mohsin Bashir <hmohsin@meta.com>,
	linux-kselftest@vger.kernel.org,
	Joe Damato <joe@dama.to>
Subject: [PATCH net-next v2 1/2] selftests: drv-net: netpoll_basic: report the number of polls
Date: Wed,  9 Dec 2026 16:35:36 -0800
Message-ID: <20261210003539.3106602-2-joe@dama.to>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261210003539.3106602-1-joe@dama.to>
References: <20261210003539.3106602-1-joe@dama.to>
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
Reviewed-by: Mohsin Bashir <hmohsin@meta.com>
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

