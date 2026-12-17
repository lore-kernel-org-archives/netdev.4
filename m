Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797468512;
	b=rbXbvmFTfP7sPVcAIWuVMHNWyhyLmmrEngOXz8GZyNIkrzJZ4tj8fdQs4zATe5K3X8RT
	 J6u0JBCq2z6/SsRDqKL8+aZTCjL7OUloeHySbAkDHxUBjlZSptNqDKHPvq5L4M95v1E/1
	 IZI7mAloaGLKE7mtKOISEbVCE6JHGUjd0EwI0gkNjuKzIGPemKfYXK/jQopzJpY6euYPa
	 Czv7Al3JVajmea8oJmILtLv6BMhxAlTIY4UhkRTmW2K1hFL2sNlHp5ao1LHBr7zqb7bRz
	 4+wnYUYNknzCgnnsLUczipX7F5t0nTSuuubAYN7kQZZt7ziz16kR5ATgZHrQIuSXxPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797468512;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=NprCms4chX0YJf2d/5HVSyF/FfYxJMqoBC1+L70Yx3Q=;
	b=uKEoFhePSr3v7+h9oXWaT2uW7hcLoi+nU+TM8udbvlp0GITw2UGwWJQCspbuIxfrJ1Yv
	 pbMfzPN+DGCsF3IKlbwfU6jtXm0S0wnTL3xj5SCJYFsOqNb3axZNQbTjjJ5+ENJhsqa4c
	 myW1d5vUJoBPBpE4ky9nyV4smM1QlTWhc8ei4yrgHMBoToxv9/M7s9FbhXVWjBRQlEMBM
	 DjKoez6YgiC1xz39qhZ5n/yPuWO8SptUNWAUDvBXJ9FtmNjGX17sDkjMVpDuksZ/XhSdX
	 VFDhaKvpIjGqbjdZxMxAStb0ibknPeWrrTNDgvxnziUu2vV75XyJATuq89xX4qGROpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CIQjVGpK;
	arc=none smtp.remote-ip=209.85.219.72
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51311606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 00:48:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51311606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CIQjVGpK
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-9243bd38af6so3702556d6.0
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 16:48:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797468511; x=1798073311; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NprCms4chX0YJf2d/5HVSyF/FfYxJMqoBC1+L70Yx3Q=;
        b=CIQjVGpKLcjz5DrIVGFIfHE9kYP3u38WaWVILajlex3xQriVnjdoUCiNOmClfK+pL7
         eDdOPJv4VQEr2oXLIPRYXXQuVmWyyTNOEdX5fjIXVgqN1OtheQvSgeUNT0tZEu69pNhQ
         6knlgx/Pq3gq3GtaAVz4mZ98xX37dlRV4/REPhyvD85nIusl7HJ+WUroq8353/4r+gVa
         /5ivNEprvdM4skKadUq/qDCWTFEr1BWkyu7Nxtkg37VCwiA3SsZjy7SyFV/CKpDgD0W+
         nzZRGZi4iMfzBEyVq2gbhlyikrapWyAPCnOMDc5zYKu2CYLhz0bax6CHOcTXekxFUVfU
         ZjiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797468511; x=1798073311;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NprCms4chX0YJf2d/5HVSyF/FfYxJMqoBC1+L70Yx3Q=;
        b=tqk6E/3nw4BTLNBXOXWHeh6qMJO0xNd4dWgI3hfS/rNIWZI9WHgA5nW0BXaK4AF+mD
         Up3mDLGdTXo0n4oS3WdxLx5yv4HX5sIlLpQ6jrhVg1CYyUMGYJcW3xvhDlb4BfTRfyGz
         YPyiTbLcu0iaUpIJgAwBs6vjRcK+hwdJru653qRI85LZDn3t4F6LyXrenkC+lEBzlcfF
         AIy1qo7nNw3LaUwDtZgMa6OXEjRs4n+0Lf0wXuuIHDx4pZzvDtCz7T/dci2b9PgCYPk6
         Rk3/oN7CP/FmEvAB/fOO7d9uF9KCo316f81UDpDxNkigvz5VojW/MkEe7RFvF0xffFAT
         YFTw==
X-Forwarded-Encrypted: i=1; AL+hErG0AbagCzUfzWZxsEP0Hl7nfX7d0bKDS/Lxb5FVoK1hlGmYlGUpJM2ql1tLrklfJ4O91Lk0qqk=@vger.kernel.org
X-Gm-Message-State: AB4q+uF/5+q6qUF9rDLPlP2UYROqT5bUveq6/D/NBJjGvnRqYwz3zkhP
	eIENdVO5jrXNI1uAn/eNl3AR/QQXacfFp9K5MaO0QwtNMmLiT4AtWSUEG6TCFg/pjFqIfiHHNLi
	5gkwlH2xKAw==
X-Received: from qvcu15.prod.google.com ([2002:a05:6214:1c0f:b0:91e:a381:33f5])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:622a:7a8c:b0:533:2c5b:d668
 with SMTP id d75a77b69052e-5603fe272f6mr55130091cf.30.1797468511024; Wed, 16
 Dec 2026 16:48:31 -0800 (PST)
Date: Wed, 16 Dec 2026 19:48:30 -0500
In-Reply-To: <20261209172046.715934-1-sdf.kernel@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261209172046.715934-1-sdf.kernel@gmail.com>
Message-ID: <willemb.1e0237b31d9e9@google.com>
Subject: Re: [PATCH net-next v3 0/4] selftests: replace iperf with kperf and
 add RR
From: Willem de Bruijn <willemb@google.com>
To: Stanislav Fomichev <sdf.kernel@gmail.com>, netdev@vger.kernel.org
Cc: davem@davemloft.net, edumazet@google.com, kuba@kernel.org, 
	pabeni@redhat.com, andrew+netdev@lunn.ch, edumazet@kernel.org, 
	shuah@kernel.org, bjorn@kernel.org, sdf@fomichev.me, 
	maciej.fijalkowski@intel.com, willemb@google.com, 
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Stanislav Fomichev wrote:
> From: Stanislav Fomichev <sdf@fomichev.me>
>=20
> Recently added iperf throughput runs (918696-924166) have not been stable=
:
>=20
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":99.60508=
305201279}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":90.65816=
851430006}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":92.02795=
621872379}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":98.78863=
365714747}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":103.3815=
7195808748}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":93.64137=
239021106}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":101.7357=
8035463773}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":78.15304=
223077422}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":103.7953=
6587818043}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":91.48843=
017237692}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":75.27885=
187718259}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":103.5323=
033205535}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":92.04284=
599832805}
>=20
> Compared to kperf devmem:
>=20
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":185.588}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":185.63}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":185.606}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":185.594}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":185.54}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":185.594}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":185.552}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":185.561}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":185.616}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":185.63}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":185.532}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":185.62}
>=20
> This is most likely due to --pin-off we are doing with kperf. So replace
> iperf with kperf (add regular and zerocopy variants).
>=20
> At the same time, add closed loop RR stats to estimate the amount PPS
> we can take (so I can follow up with open loop RR).
>=20
> v3:
> - rebase on net-next, pass sw_test rather than nsim_test to
>   NetDrvEpEnv in rr.py and stream.py, as commit 4a8b57fed52a
>   ("selftests: drv-net: rename nsim_test to sw_test") renamed it
>   (Willem)
> - add Bj=C3=B6rn's Reviewed-by
>=20
> v2:
> - fix the ruff UP045 warnings (Willem)
> - send with matching From and Signed-off-by addresses (Willem)
> - say that the first value kperf reports for each metric is kept, rather
>   than the values of the first flow (Sashiko)
>=20
> Stanislav Fomichev (4):
>   selftests: drv-net: kperf: support request-response tests
>   selftests: drv-net: add a closed-loop request-response test
>   selftests: drv-net: add a kperf stream test
>   selftests: drv-net: remove the iperf performance test
>=20
>  .../selftests/drivers/net/lib/py/kperf.py     | 33 ++++++++++++-
>  .../selftests/drivers/net/perf/Makefile       |  3 +-
>  .../selftests/drivers/net/perf/iperf.py       | 23 ---------
>  .../testing/selftests/drivers/net/perf/rr.py  | 47 +++++++++++++++++++
>  .../selftests/drivers/net/perf/stream.py      | 40 ++++++++++++++++
>  5 files changed, 120 insertions(+), 26 deletions(-)
>  delete mode 100755 tools/testing/selftests/drivers/net/perf/iperf.py
>  create mode 100755 tools/testing/selftests/drivers/net/perf/rr.py
>  create mode 100755 tools/testing/selftests/drivers/net/perf/stream.py
>=20
> --=20
> 2.53.1-Meta
>=20

How serious are the Sashiko Medium findings. Fix in v4, fix separately,
or safe to ignore? In particular zerocopy test while falling back onto
copy when prereqs are not met.

1. Patch 2/4 (rr.py): _report() passes optional KperfResult RR fields
(defaulting to None) directly to ksft_metric(), so a parse miss silently
passes with eight null metrics and no kperf log dump. Please validate the
expected RR metrics before calling ksft_metric().

2. Patch 3/4 (stream.py): tcp.zerocopy passes --zerocopy-rx without
configuring the can_map_frag() prerequisites (tcp-data-split,
hds-thresh=3D0, rx-gro-hw/MTU) or checking mapped pages, and ran slower
than copy in v2 NIPA. Please either configure/verify those prerequisites
(skipping when unsupported) or drop the zerocopy variant until the
follow-up setup/kernel fix is ready.
