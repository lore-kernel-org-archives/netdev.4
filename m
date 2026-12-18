Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614333;
	b=TOewJtb7XcFo++FZDv11uVYG7fn4enbYTme6bXL7+/6ogwYOKIWKg4NnA8Id1WFv93ZQ
	 fv5qTYV7qGDnYCy8Gpq5jST+1x/fP9PMgY7U0xE0z+/O8Tz33icQ7LsPnHlf4u+ofbiJ4
	 OSm26R7UQS/eeZyWNuVIrptTv/mLu7qZA+rlRF73Wh2e0tUHsK45wJES6SM0wMUsVpZmc
	 Obn1eeak5u7DSV6XIatYf+nvZ+XageUPdtxM2XH/wQGOQG0YG9qsDlr2nB2R7Q8GaDwU3
	 zzkA61yd7td/19MWim0+12cgRgvVYrbaEnCMehUt0FLBBkC6If2V3ixEXbbbNtb2ADQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614333;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=+rqYrWlzPmwpCzUpWSRObwtUS/fl7WD+/v12Lp6S3Bc=;
	b=tgnxXtHui5KVkiNI+rdLXYIDcqUKLFUEq2Km/22r5wzUqE3wAY/hed7YvPFj3Z/ykpB9
	 2JTeuRVlNpUH14uV8oBU9oAtZAjyqM+bR/mO5GPeCQ3o5K4UU3dnkMgHrRmWZXrxzRLMe
	 xCQnjDRgihY/cMIo+YTes6ITvTI5IMQRdJ7K2G98d9Jrt1LekOlbYJa38wYa4HDHmWv/l
	 HsCv3GqGvKcul9r32XRqTOJlk5aqy+G4jweescnpLrgpsQ8wIw8Gljn1VWf9RolPZ4knt
	 qPKvvzVpHGH4t4trwE4s2EQl9dicADFfSjMXREEeCPWFmSyqQWExwuOIoWHAiyDBA2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ivh6z8eb;
	arc=none smtp.remote-ip=74.125.229.136
Received: from mail-dl2-f8.google.com (mail-dl2-f8.google.com [74.125.229.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CEDE606A69D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 17:18:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CEDE606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ivh6z8eb
Received: by mail-dl2-f8.google.com with SMTP id a92af1059eb24-1379d236149so712333c88.1
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 09:18:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797614331; x=1798219131; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+rqYrWlzPmwpCzUpWSRObwtUS/fl7WD+/v12Lp6S3Bc=;
        b=ivh6z8ebc1J2fNOO3GswMI7gBAT9Y2aLDcKg2rDObRuZ131m0xJK74cv8qn2SDG5a1
         0LosG4K9FaoCZRqA2C6E+fkwQtc5SAXSH5r4x4kKmI/BRVlC0RcBK9F6xT7x0z13s2Dl
         bBibLforrbdmDa9yQWZ3ZnIbKMAHgLvWnzvwUwYPb4O2EcBmYzjLK0r6X14otM6FlTpS
         ojzipxjYf6wzw/LKDDgvb+ZMzUHQEsiv8DBBypj9EGXW0h4stDBKqsNAlDR5dbKaHUbc
         mhmdQ3Cc2Z3fEP6V5wmJCGM0Nrba9Ur2B+GId26211xJz2l+Tbcm2kituAp4E65wmIRI
         4uPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797614331; x=1798219131;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+rqYrWlzPmwpCzUpWSRObwtUS/fl7WD+/v12Lp6S3Bc=;
        b=PYZ+P3OReuYDSVr4LGrLwyGHa6q3bsg3HxgsJGF0K8EMhusQaBMymzrv8tkV5mNT8o
         s6jtl7ZbEVvy4EBkGbwJg/BVwDXBWTlUd+iVLgOMzkq6bAt7mw/uKv5BscP/O3/SGKCD
         3V9bHBLFSBOu8nQk0+I4alwy5BTQfU0b78wcitAdR8zDSMn/g9U9MIFb78J68eQb6hF8
         XJv8xLVR9RcKJ/shKH47grRQAQugNGE3UXXUlkUw5uvE4Ya7xLrcedGvI1F0n+sMDLCw
         650YGdexyaXMohdjTVvg73Dyt8kih4EPzWFEq/JSgxQOcssNye8d8I+OdXNrwqzJ/wNt
         JFRA==
X-Gm-Message-State: AB4q+uF5Ul04iWVjoowXJ56QSZ4kMoc6bqW9KWqOOoztwyQBu7sN/wu9
	CkWyX/8QeE5fqHIwD+4XAbx7LH9pVYHVYtnG+gMwH0v5/g2JNFqesRaA
X-Gm-Gg: AZFdTZcjJYDpxoFVpBgaosrAVPgMPM83KmT537t0a5wb0thXcFDiu00r/hOfzHoVSSS
	zvnh7GIAvkBJMOeK0Yhii4rF6m4/BDTYU7FNERbB5CItDwB4YYxUVGJCgAIQuVJOTKW86x/v49a
	XpBEMyBfVJplislnIsqD3hhD4bu2Er6B002T1hIMAHUEQKwC+lqeoFdOqRCxhXGX1Y2zcejf8R6
	pQJrgVnG1xP0c3O5+QKXBl+uQphlE5dlzBvwjWXufoFXKymBzp7Lxk+SKZuwK8FZtqi9vjhFssR
	yPRapTDEqReAgeg+i9AbnyFkiMEt6l5HMuOgPDNTIUmhAFahFmtpeAh+9cAft86dnFMhdNjQiFA
	aOYGJ0/odqBHLPRD3vCpuX5kcn3MS0tNUBKSlA7zZyohDbLLwR8e+CPQNVjgiutofVDKJ1wYRx9
	iwL0bba3prkYDvgSy2fXv2z2/7hVVVzvdqAeoNxU/SCFgrQa9sTx/9XKSOWwUuUNfNv/FCObdEt
	j/glTr7eZ0i7cK1qRpdfAlkZHZYT5ZR0HDSg2WccYdxvOSUM9xh7h3olLrFJS/RoqoIGAmQ8cjz
	1KXdjxSGuKjYvw2a/bGjJ/LeFfaa9LCCVJ5NVPzFFpLg
X-Received: by 2002:a05:701b:464e:10b0:1b6:233a:65 with SMTP id a92af1059eb24-1bc08bcaa1fmr5674561c88.14.1797614331009;
        Fri, 18 Dec 2026 09:18:51 -0800 (PST)
Received: from localhost ([2a03:2880:9ff:74::])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78418aec6sm28396878c88.4.2026.12.18.09.18.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 09:18:50 -0800 (PST)
Date: Fri, 18 Dec 2026 09:18:46 -0800
From: Stanislav Fomichev <sdf.kernel@gmail.com>
To: Willem de Bruijn <willemb@google.com>
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@google.com,
	kuba@kernel.org, pabeni@redhat.com, andrew+netdev@lunn.ch,
	edumazet@kernel.org, shuah@kernel.org, bjorn@kernel.org,
	sdf@fomichev.me, maciej.fijalkowski@intel.com,
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net-next v3 0/4] selftests: replace iperf with kperf and
 add RR
Message-ID: <ayVq9lTz4UPfH7Zf@devvm16445.scu0.facebook.com>
References: <20261209172046.715934-1-sdf.kernel@gmail.com>
 <willemb.1e0237b31d9e9@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <willemb.1e0237b31d9e9@google.com>

On 12/16, Willem de Bruijn wrote:
> Stanislav Fomichev wrote:
> > From: Stanislav Fomichev <sdf@fomichev.me>
> > 
> > Recently added iperf throughput runs (918696-924166) have not been stable:
> > 
> >   ktap-metric-json: {"goal":"higher","name":"throughput","value":99.60508305201279}
> >   ktap-metric-json: {"goal":"higher","name":"throughput","value":90.65816851430006}
> >   ktap-metric-json: {"goal":"higher","name":"throughput","value":92.02795621872379}
> >   ktap-metric-json: {"goal":"higher","name":"throughput","value":98.78863365714747}
> >   ktap-metric-json: {"goal":"higher","name":"throughput","value":103.38157195808748}
> >   ktap-metric-json: {"goal":"higher","name":"throughput","value":93.64137239021106}
> >   ktap-metric-json: {"goal":"higher","name":"throughput","value":101.73578035463773}
> >   ktap-metric-json: {"goal":"higher","name":"throughput","value":78.15304223077422}
> >   ktap-metric-json: {"goal":"higher","name":"throughput","value":103.79536587818043}
> >   ktap-metric-json: {"goal":"higher","name":"throughput","value":91.48843017237692}
> >   ktap-metric-json: {"goal":"higher","name":"throughput","value":75.27885187718259}
> >   ktap-metric-json: {"goal":"higher","name":"throughput","value":103.5323033205535}
> >   ktap-metric-json: {"goal":"higher","name":"throughput","value":92.04284599832805}
> > 
> > Compared to kperf devmem:
> > 
> >   ktap-metric-json: {"goal":"higher","name":"throughput","value":185.588}
> >   ktap-metric-json: {"goal":"higher","name":"throughput","value":185.63}
> >   ktap-metric-json: {"goal":"higher","name":"throughput","value":185.606}
> >   ktap-metric-json: {"goal":"higher","name":"throughput","value":185.594}
> >   ktap-metric-json: {"goal":"higher","name":"throughput","value":185.54}
> >   ktap-metric-json: {"goal":"higher","name":"throughput","value":185.594}
> >   ktap-metric-json: {"goal":"higher","name":"throughput","value":185.552}
> >   ktap-metric-json: {"goal":"higher","name":"throughput","value":185.561}
> >   ktap-metric-json: {"goal":"higher","name":"throughput","value":185.616}
> >   ktap-metric-json: {"goal":"higher","name":"throughput","value":185.63}
> >   ktap-metric-json: {"goal":"higher","name":"throughput","value":185.532}
> >   ktap-metric-json: {"goal":"higher","name":"throughput","value":185.62}
> > 
> > This is most likely due to --pin-off we are doing with kperf. So replace
> > iperf with kperf (add regular and zerocopy variants).
> > 
> > At the same time, add closed loop RR stats to estimate the amount PPS
> > we can take (so I can follow up with open loop RR).
> > 
> > v3:
> > - rebase on net-next, pass sw_test rather than nsim_test to
> >   NetDrvEpEnv in rr.py and stream.py, as commit 4a8b57fed52a
> >   ("selftests: drv-net: rename nsim_test to sw_test") renamed it
> >   (Willem)
> > - add Björn's Reviewed-by
> > 
> > v2:
> > - fix the ruff UP045 warnings (Willem)
> > - send with matching From and Signed-off-by addresses (Willem)
> > - say that the first value kperf reports for each metric is kept, rather
> >   than the values of the first flow (Sashiko)
> > 
> > Stanislav Fomichev (4):
> >   selftests: drv-net: kperf: support request-response tests
> >   selftests: drv-net: add a closed-loop request-response test
> >   selftests: drv-net: add a kperf stream test
> >   selftests: drv-net: remove the iperf performance test
> > 
> >  .../selftests/drivers/net/lib/py/kperf.py     | 33 ++++++++++++-
> >  .../selftests/drivers/net/perf/Makefile       |  3 +-
> >  .../selftests/drivers/net/perf/iperf.py       | 23 ---------
> >  .../testing/selftests/drivers/net/perf/rr.py  | 47 +++++++++++++++++++
> >  .../selftests/drivers/net/perf/stream.py      | 40 ++++++++++++++++
> >  5 files changed, 120 insertions(+), 26 deletions(-)
> >  delete mode 100755 tools/testing/selftests/drivers/net/perf/iperf.py
> >  create mode 100755 tools/testing/selftests/drivers/net/perf/rr.py
> >  create mode 100755 tools/testing/selftests/drivers/net/perf/stream.py
> > 
> > -- 
> > 2.53.1-Meta
> > 
> 
> How serious are the Sashiko Medium findings. Fix in v4, fix separately,
> or safe to ignore? In particular zerocopy test while falling back onto
> copy when prereqs are not met.
> 
> 1. Patch 2/4 (rr.py): _report() passes optional KperfResult RR fields
> (defaulting to None) directly to ksft_metric(), so a parse miss silently
> passes with eight null metrics and no kperf log dump. Please validate the
> expected RR metrics before calling ksft_metric().

Let's deal with this one when it happens? Maybe, presumably, this is
for the failed kperf runs?

> 2. Patch 3/4 (stream.py): tcp.zerocopy passes --zerocopy-rx without
> configuring the can_map_frag() prerequisites (tcp-data-split,
> hds-thresh=0, rx-gro-hw/MTU) or checking mapped pages, and ran slower
> than copy in v2 NIPA. Please either configure/verify those prerequisites
> (skipping when unsupported) or drop the zerocopy variant until the
> follow-up setup/kernel fix is ready.

Yes, it does currently run slower, I will follow up with fixing the env
(and then we'll track perf to make sure it does not regress, or maybe
add % mapped parsing as well, not sure yet). (and there is that pp
issue I think you should be aware about)
