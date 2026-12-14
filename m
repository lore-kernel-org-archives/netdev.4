Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275442;
	b=KV7O9F01RM/A4jDIz5pR/wgZTp/+KbY72+PlhLwU0J3FdGyVSwV1LSd2FjysehTYjIXL
	 jy+fLndOGb0VFpgakBysi1Xpor7LIWkEFq4SDOdMh0bmrswoG/zXfPbePAfg4oUwFsuLz
	 cvWlAE3ujicCiw8L06DJGl7N8wGstftuHFzHCiK2vcSjDnbXFObFTCQXi2VZ1Ei7BEzP7
	 SQCV9EcV5aq2JXLoI/9VuXHAhndORy9rdOZz30i2fmP1Cq0vVYwxbRyMNfovbOEabSnpu
	 1yGym86SzxhQ10gAkf2PhO/CKZP4Cjl6GWvkENqtRrcojHUdlccQSUMi9O5fo2dUjWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275442;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Dyv8tQq+eceT/9T9eouauxPI2sYni7g9tN2m7Ql8XGQ=;
	b=eweePt0LQJeIQgPdTXvihhn0k/kDuJt0B0mNeG/3KHJzjkhpnzW5cIuajTvqnSEHRJtO
	 V5LJInk3QI8MVgiCQNow6WfcWmAiUs/H3S0CzVlJ9ikU19SJT9gShH0cArPe60eD34zX2
	 1zENldQ2qD2zuwKt4iYuE/LL0AyqVjc24NcSOmay0Shba/nLYes3UX5uZGbAs9DkPt+DM
	 YEhIIUm5Y626hfoPzJ92kb5Oy9wtORgfnGb1G8hZeAgtlqL15HtoByIUIOJXHVlsHYFe3
	 HixlJ6TCUzaZ/MmzXlbHDd3LDsYntiO3iQm9VWPA7mbAzoEtziGHq0BWU0ceTCn50uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="W/383/dz";
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6A76606A33C
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 19:10:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6A76606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W/383/dz
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8b2382bf051so1777434b3a.3
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 11:10:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797275441; x=1797880241; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dyv8tQq+eceT/9T9eouauxPI2sYni7g9tN2m7Ql8XGQ=;
        b=W/383/dzcNy01qD+ZOGo7D3580OZ9IY4Yq/6esIb916WVdnJLWvony+lvz6PIabm5w
         PhDHYukAxDLIaoBOa6O3mqeLWqYJj6LKMpO2JP7TXstLOYAuCTJGlsmZuvQWQaFlAURO
         /tgCtrPr/8ewdiiadpOk9FpGGrJUL5yLI3XEQwOnpIZYO8O7Ype8OyFiUV1sug/26BT5
         qnJw8JtByUVnbo1nwZqEXkwPv0S8bZ8UWmb3QjQYdjpFHM6lHEGuFqmiDIbrwurRCEwD
         1cfWscJL9FZfBi4IMODQlIAEkUYZM1uPzZbh+DHVxMiJGTFY29J8gW01189OlywPGJWg
         TLZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797275441; x=1797880241;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Dyv8tQq+eceT/9T9eouauxPI2sYni7g9tN2m7Ql8XGQ=;
        b=lAO/DRkh0fu000zfOjW2LA3nHV4aN48qDI4lkiYjk0pms0AfSDw0ZqBWyOJjCPhOuQ
         /zENnOEmT1l9pQCYkaMD7yrNNVhS4y/D+N3bHYMI2Sn5k8Itt5ZXJAdk+j7D83LjM/+t
         mt/MQnB5oLTo0CmEmQEsl+NrRfD1PDm/qH0rM9+zkguI3l+btggpb/YHThqtvjt1j4T0
         Nc8lI6KtZ4PQE9yNr2is+BUwW45c/3LHO34X/S8uuxyG9g6xsVgN33EeeVASXQkGlimX
         mtOz4wkRsp3YKFDGaQr/dVBVujN8ElUX8OG+1tUEAUAllTHXGyDNwWw0d2Cq3zaNB2bG
         Edxw==
X-Forwarded-Encrypted: i=1; AL+hErHl/haiRZJOR802vKemG6Js8nwpR0NJ/GaVVnOB/HGh5nIzH7kEW/NrQEGbrdNy6ok+WZvpBPc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFV6w1mdGxyKIPQmqLNhHV91ssMhPQG4no1JaQ1Ua7bFLg3zPLu
	r6GRnc5otzKRRg1hjDpTVzWPdtzymRza9AP3a38JGioQRmDudVvXJrO5
X-Gm-Gg: AZFdTZdP/58ZriOZR9QJjIC5katJufyHKSvxmFCiuOH5j/kx04sjEZ8tUnlLd+vYA/Q
	nC2opHacxUK5c2XzD7QR8LlPmuoD8ErBpQJVeqbR5BoCPINHO48d+sz66dRTBirp5fybpSvD4V0
	0fdfeRXczoF0ik9aJ1yVF0qPCoWRexVwLI4ga72ehMbchpxBGTSS1dmfL/nx/296bZVNGmySA0/
	P6SRp0W/32lVqumoZ7vFl4vhmIW4mwyTthC5MtmT7UMt4MYFnOkMAU1F3IVBgVXUbEiwCDcyWID
	iCr9wvptkLkdphbAjid6g5uC/PeZZOIoR33rUlcosOjHBg1ykIRZhgXtD3snW3P0QSwUqBNEaYq
	d6oPLV0+3bGB8DBOuPt9b3Yz0ZZCD4eRb0nDZkEk5Y4ORLLZ9ENl6He6mtKVuqUDlmB8pYyiPzo
	9IDZTH/W7+GCfsx5hFIE6l+HAVlpKSCZ8vrf0/2YvTU8hm3w5OLEMDE1drQIEJ/SOrkA2UsDQGu
	eIyeWTbR8RMMGjeCBkas0wUVh3M0Gd1qfsgA0BGqg2rZ49sbMY7dciSMaUBAOUxPbEuVAkXt7d3
	4T15chONP2w1Kx7BfuAyXkAj29R4u5tNARQwibDPISzbTz/j4MDm6XSjSv84xXIly75BLMD9q5K
	7PCsV27eKgPeI2HjQRLAqOZqs528fXA==
X-Received: by 2002:a05:6a00:32cb:b0:8e0:467b:9b28 with SMTP id d2e1a72fcca58-8e9eaabbb6fmr5258046b3a.29.1797275441095;
        Mon, 14 Dec 2026 11:10:41 -0800 (PST)
Received: from Inspiron-14-5420.. ([2402:e280:21c6:671:86e6:5008:374c:ddd9])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea89b082bbsm3984327b3a.29.2026.12.14.11.10.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:10:40 -0800 (PST)
From: "Hemendra M. Naik" <hemendranaik@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: ast@fiberby.net,
	davem@davemloft.net,
	donald.hunter@gmail.com,
	edumazet@kernel.org,
	hemendranaik@gmail.com,
	horms@kernel.org,
	j.koeppeler@tu-berlin.de,
	jhs@mojatatu.com,
	jiri@resnulli.us,
	kuba@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	liuhangbin@kylinos.cn,
	netdev@vger.kernel.org,
	pabeni@redhat.com,
	shuah@kernel.org,
	tahiliani@nitk.edu.in,
	toke@redhat.com,
	vishy0777@gmail.com
Subject: Re: [PATCH net-next v11 4/4] Documentation/netlink/specs: tc: describe fq_pie per-flow class stats
Date: Tue, 15 Dec 2026 00:40:32 +0530
Message-Id: <20261214191032.11152-1-hemendranaik@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <179649826362.3148.7609035964951816843@kernel.org>
References: <179649826362.3148.7609035964951816843@kernel.org>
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

Hi,

Please find our reply to the review comment below.

> Could _decode_struct() stop at the end of the available data, or could
> the spec stay decodable for the legacy 36-byte layout in some other way?

Documentation/netlink/specs/tc.yaml tracks the current in-tree UAPI, so
tc-fq-pie-xstats needs to match the updated struct from this series.
Handling shorter payloads from older kernels is a general pyynl
_decode_struct() limitation (as seen with tc-fq-qd-stats as well) and
is orthogonal to this change, so it does not need to be addressed in
this series; if desired, that can be fixed in a separate patch series.

Thanks,
Hemendra
