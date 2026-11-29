Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795961929;
	b=jx3ZdbdlTfykjnQGkbjdCamn4LJMWiXzmjeb0vLavtSjPo0KhIMDrNtNwIdpQ+kau3m5
	 gFl98DPogMCjlEFPV8vxLVDMZyTxzAGc5Tx+VN7IWp5J0MpZlKCmmo/j7rixVNTAtaw8Z
	 JBsZUPZ5plN1PKuqhFVLAcd0I+fvDq3l6moZdYQXc3GIBrPjq6Gf11uyq054Zw52pVyC/
	 IiLR28KiELUSKtyPiI3FiQA5q2HjhA45qAnnn/o81wB4U9fG3yxgASo1lEXp7GonM2NIp
	 vdC5yGqNF2qO9wz+IBeAc75N4ogS9okWA8PxkACDPL0mOxl1khaQqVkk9zvFZZHW4/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795961929;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=hfsRI1GfXzzvIQ4MPTN8PSh2FTyZ8TCcHE9L+yF8MB4=;
	b=Pk8UvujAn9BTOiVPi6Whpw76E1wsEOj+0HUz0apt8ytltkFWIoUpnIi/JRw1Pb9A8j/Z
	 RLB597vccUW56ha0BRdqZ9pBMEhswPwzE6cerfsuCmD7vLKpI27bSEnV5KGXUugvsaVqI
	 b/1piC9yBwa07HOOiGdhZZv5GnW5Ho+iqcnfYENQRbBDBGiIRcHBCn7p3ktyD94FnnFzs
	 q+xLRRfXsZmOAtpjkPVGvhfFEp7n2HRSahDOFDK9VEj7+rtw4G+XJKKddyQdzIqXUVhJe
	 qkTnD4548URkVHiIinsoEGSNT0cM/Rm7DSpCBvV32bQg2u6qwPvtmBGlhpbEVepF17Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ia2XQCAP;
	arc=none smtp.remote-ip=209.85.222.199
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F168606A31C
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 14:18:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F168606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ia2XQCAP
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9496ff065bcso1294366985a.3
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 06:18:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1795961928; x=1796566728; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hfsRI1GfXzzvIQ4MPTN8PSh2FTyZ8TCcHE9L+yF8MB4=;
        b=Ia2XQCAPUjeQEU5wcz3iNeN/VN4KCghA1KVmJy4mwnW0IpuRqeIs9EQgD/7fwkGvk+
         QS+8iZxU1CmZr3P3cHRfrUONzWpP9Qy6tlfaj/vsa10kSIFNzAE2Qsc1AidOsJ3oO5Og
         M09D++nJEuVDZfe7DSetNFodsuxMm7VTa9BFbEaw7tzGdbmO+WjffJAehQfPsO4uoKv8
         Vo6xCSx1I00Ahx2RXeSr+DK0ktuvIYiDV7cECKVVDIW3vh2TqW32kk675gYqJCrvzyAp
         5BegCS3bclknusrJBJkyavn2uVGfQWJg/r7H1Zf5Qd+tBSywy7c+ICBrNjI70bIwH1Z/
         CaEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795961928; x=1796566728;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hfsRI1GfXzzvIQ4MPTN8PSh2FTyZ8TCcHE9L+yF8MB4=;
        b=cVtIMGOKkZhXC60rmVvWa8OTXtw/3FhrDN1ZvQTs5bAjEr+TdgOk4li65LPd0Ls2fg
         udHVhRclOu5HxKkIktIXZiViLTyglUfwQW4pUrFlDAVckMnUbGEZR40Z3JdP9eVLLeMV
         6BjS8CI3H1neSRFhpCOfbLmXlC7dgdFt6olZxg5l7KG+SydC7N9YyehQZG6c0QLTNuau
         KtsUAvoKUBqWXytyWftoh3jVUhmmN4bVe5JuxljgN6fG5zN6zq/Oysfy//1stFzmM9zY
         h/ciXrrhh4AAxEF54DtCFr32D8TY7EV/HBSXjOmpY73aVX9dXVu2h27wlAL1Mu6I7vUd
         Ef/g==
X-Forwarded-Encrypted: i=1; AL+hErER1QJFFBm8D5PGwCCTHI7A0w+lAH/f5Sosk285CwUDPExegeWhv8IuCJX5ACwqvaYhHA5m9rI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+5XiROGbwZTBzTBxmHePyq/iirVoapuYFofJUb7mSZHx8WNPg1
	nD/D9y2sZXM1tCNyxWgSEbUh5pBsfp41yZ8NvJST/d7uoTx8fCxhISpMgMz2OlAGKcTtbDPQV9c
	pOhP09PPttg==
X-Received: from qknte5-n2.prod.google.com ([2002:a05:620a:2405:20b0:946:7d9:9d53])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:28c8:b0:949:7acc:1695
 with SMTP id af79cd13be357-949ba6c5900mr5169306985a.0.1795961928077; Sun, 29
 Nov 2026 06:18:48 -0800 (PST)
Date: Sun, 29 Nov 2026 09:18:47 -0500
In-Reply-To: <20261123174120.505808-1-sdf@fomichev.me>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261123174120.505808-1-sdf@fomichev.me>
Message-ID: <willemb.17e91dd72a646@google.com>
Subject: Re: [PATCH net-next 0/4] selftests: replace iperf with kperf and add RR
From: willemb@google.com
To: Stanislav Fomichev <sdf.kernel@gmail.com>, netdev@vger.kernel.org
Cc: davem@davemloft.net, edumazet@google.com, kuba@kernel.org, 
	pabeni@redhat.com
Content-Type: text/plain; charset="UTF-8"; format=flowed; delsp=yes

Stanislav Fomichev wrote:
> Recently added iperf throughput runs (918696-924166) have not been stable:

>    ktap-metric-json:  
> {"goal":"higher","name":"throughput","value":99.60508305201279}
>    ktap-metric-json:  
> {"goal":"higher","name":"throughput","value":90.65816851430006}
>    ktap-metric-json:  
> {"goal":"higher","name":"throughput","value":92.02795621872379}
>    ktap-metric-json:  
> {"goal":"higher","name":"throughput","value":98.78863365714747}
>    ktap-metric-json:  
> {"goal":"higher","name":"throughput","value":103.38157195808748}
>    ktap-metric-json:  
> {"goal":"higher","name":"throughput","value":93.64137239021106}
>    ktap-metric-json:  
> {"goal":"higher","name":"throughput","value":101.73578035463773}
>    ktap-metric-json:  
> {"goal":"higher","name":"throughput","value":78.15304223077422}
>    ktap-metric-json:  
> {"goal":"higher","name":"throughput","value":103.79536587818043}
>    ktap-metric-json:  
> {"goal":"higher","name":"throughput","value":91.48843017237692}
>    ktap-metric-json:  
> {"goal":"higher","name":"throughput","value":75.27885187718259}
>    ktap-metric-json:  
> {"goal":"higher","name":"throughput","value":103.5323033205535}
>    ktap-metric-json:  
> {"goal":"higher","name":"throughput","value":92.04284599832805}

> Compared to kperf devmem:

>    ktap-metric-json: {"goal":"higher","name":"throughput","value":185.588}
>    ktap-metric-json: {"goal":"higher","name":"throughput","value":185.63}
>    ktap-metric-json: {"goal":"higher","name":"throughput","value":185.606}
>    ktap-metric-json: {"goal":"higher","name":"throughput","value":185.594}
>    ktap-metric-json: {"goal":"higher","name":"throughput","value":185.54}
>    ktap-metric-json: {"goal":"higher","name":"throughput","value":185.594}
>    ktap-metric-json: {"goal":"higher","name":"throughput","value":185.552}
>    ktap-metric-json: {"goal":"higher","name":"throughput","value":185.561}
>    ktap-metric-json: {"goal":"higher","name":"throughput","value":185.616}
>    ktap-metric-json: {"goal":"higher","name":"throughput","value":185.63}
>    ktap-metric-json: {"goal":"higher","name":"throughput","value":185.532}
>    ktap-metric-json: {"goal":"higher","name":"throughput","value":185.62}

> This is most likely due to --pin-off we are doing with kperf. So replace
> iperf with kperf (add regular and zerocopy variants).

> At the same time, add closed loop RR stats to estimate the amount PPS
> we can take (so I can follow up with open loop RR).

> Stanislav Fomichev (4):
>    selftests: drv-net: kperf: support request-response tests
>    selftests: drv-net: add a closed-loop request-response test
>    selftests: drv-net: add a kperf stream test
>    selftests: drv-net: remove the iperf performance test

>   .../selftests/drivers/net/lib/py/kperf.py     | 31 +++++++++++-
>   .../selftests/drivers/net/perf/Makefile       |  3 +-
>   .../selftests/drivers/net/perf/iperf.py       | 23 ---------
>   .../testing/selftests/drivers/net/perf/rr.py  | 47 +++++++++++++++++++
>   .../selftests/drivers/net/perf/stream.py      | 40 ++++++++++++++++
>   5 files changed, 118 insertions(+), 26 deletions(-)
>   delete mode 100755 tools/testing/selftests/drivers/net/perf/iperf.py
>   create mode 100755 tools/testing/selftests/drivers/net/perf/rr.py
>   create mode 100755 tools/testing/selftests/drivers/net/perf/stream.py

Please fix the 8 new ruff UP045 type-annotation errors in  
tools/testing/selftests/drivers/net/lib/py/kperf.py and align the From and  
Signed-off-by email addresses before respinning.

--

pw-bot: cr

