Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798552908;
	b=vI72VmfLqoUwnOpgKiW7EshUWHWB1CdnfTTN4S13isInZezv0BedDyGfTXT/DUei0Oe1
	 So1gHFxs0vGfwwOjUUEsdlRupD/gHC0kYayNJlsjRIU+Pk/SjSchz+JDMhiLvG/yYqsu9
	 9B7q1UU9gjXp4B1UYejx4gPrU79dImqsui2ISgRubpb6g3PfTTNSxK+EnAkmIdKbLtXyw
	 NJknbkU2Cp/RpAH6Zcl/7Dt+PF5Ti886BK/CDwpMQUUcvuWo9KGe50fn442O/6H/AbWvF
	 iBoUpb1OyFKTXEWx8jmOnUVgHSbtBk5RPNZcA8G08J9Y1lc8n4KnPk/1Zo76NT8U29g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798552908;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zCK6ckEyDFApQFqc6Ze1a0qfuRILJMvApzYfrf50g/0=;
	b=wgFEdttd32tq+VR79t9tFb6OV2Ng0vAEPFKAKZhJ2xkg19GRogKLeqLiNesOspcOkH5H
	 TfAwO01gcClGwv9MqVlzp/0hLHtssSXaN0cGtH7VK/4a3XRNbFnY1Af5Vr3tqDuD3B7vF
	 TXfm5KaCuXTSSn9XxKon+/CVjSdl+XAx36i4DNZcjg78DsGx0Hk+m+I2DUDg9gcyipSGj
	 G/10dC8g3k/KsBIcJz9pNHcda6jCUd1BkJrRZV+KR1p19dkBFUleaP7n5DEckpoQnjxMo
	 O7c3MYXxWpNEvp2ur+NaiTgQ8Xz4jKP9Q2YmNlMs9WqqshVkG3WTtE6+5uxPU3NZhJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m7R4vay2;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37DB4606A699
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 14:01:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37DB4606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m7R4vay2
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3bba3c1e0ccso2598538a91.3
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 06:01:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798552907; x=1799157707; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zCK6ckEyDFApQFqc6Ze1a0qfuRILJMvApzYfrf50g/0=;
        b=m7R4vay2huOa2LiBcQofJmzBfB4GGRBfNleUM7kep15Ko/F9J2tDK7hA9i3PKUXRLj
         1m8C0GaAr2+pOOe8HVq7HS42yFTjGAnKgLytNvuaqkveZFu8lS5al0Hs5y4lKqTdKqB6
         zdKgrnt+pobsDLBi+2b0weoUHWAOVa0KEXWo5x8YHBXJFY7CoWaLAKXds8+xmRjI1bNu
         so3gMiWW8McP1mrarbsWugqjrvYV/E6RhACgKmgn0O5aIjs+p1yBWfb6+2/2lWl4yD40
         2oRtHaKw/x9+210bZgIy2WC/5TVLWsE9qMFwuqAkcpByxvq7CNrT1m071Za28eWaMq1k
         lokw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798552907; x=1799157707;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zCK6ckEyDFApQFqc6Ze1a0qfuRILJMvApzYfrf50g/0=;
        b=zj57VUGhNgp6IKw/Y5NzP7SyApsvcfqs9XQzDnh4Rdc1qkH3QXoV3xn39muKIiTdT9
         2eMNatwV/vlXVuOvB5EYOixSkXe6JQe4cCo2k/5m2q9smvZ44QPaQhOA/CVd8IQ3Zenb
         WJggicfVdtLQj9U5InHjA+13YvASQd1YW2tHQ5ouCYPvqtfsH1OddJzfYFEW37Fgknl4
         3r1MHIuEOeLaBJvmAx32ivAJY8m5leE7T2dMfOm2cEsexm4EJsYcQz1BZ4EkLISwYak4
         f9neGLbDB74FkG2jAm11f/V8Rvny46DZTt/sYnU2nPU35+PM2aVBcBn3ka5/YP3Uoe2/
         ww4Q==
X-Forwarded-Encrypted: i=1; AL+hErGQnHOdWWgilhYZcgXr+GCiT60uqlk4Fm5m83uivSBYeTNojBakchEn0ocvunmjtWaNaz56ZTo=@vger.kernel.org
X-Gm-Message-State: AB4q+uE5PaIgrehNrQQcAUdq5UBOg2gHdR5tHlNotSf3Rz0f9ihKezIV
	aNQxcbb2ly3Mhr6oJbUiwmA3bB+74V90ske6pnHU//aJLUXlEmb3MBNXMG1FyA==
X-Gm-Gg: AZFdTZdNrlTww+T8zTD+DHRLvqhimdzYAbx4fdIm7C2YBKa2QhxG2F+Vy5szPrfteIa
	XQtaUVTWbOy2UbASpy5VAVVLFw5QN7Er2nPDD95PssHdbJw4tW0cPLJz358Tyvey38R+RHApUTb
	8e0p4tNtRg8xVwYOZchCDM5waPOWFlXByXuUHtzFRlIeAFdSAvhaNKuBzQGK4IgiSX+2yFh/vZF
	e8fKOQg5CawrlDYH22uB3vv4KDLnWdNHjUKWBvmbttYF+yUY8d0JrlgE7ZQ2IxMbfLWgpD3aGFp
	d0z6BntrKSeiDBiLQI2xgmvXqFrMEBTSqhJ0YAbBUA5a683cBmeXerj4CF0GtMAgnfTTJGyin6Y
	ZfzJ9U5MqSVw0fwgDz2vFyyPviS633eimtU4R6GAlujYOSOKZOAfB3LcXLJ2N69e4Tap5GertXN
	VvExIYyOJfrO3Cp/YmQtZcYxHN4c5J/jwIIHk4/Ygl9E28vlwpoHYimZ9qwgPXOH6rA3I9VdCtX
	RkdBnDMIrfTXrbB/aZE0VCJ6o4DsLquP8Z1mWtzqs+uSChGIqfV+24dgElIy3odtarixBygTIlE
	6ufLffW+hkIHn+zzTJCkDivgfQ8BO224wbxmehMPrCROOtsk+FlQrvl2Md0KuLTTYA==
X-Received: by 2002:a17:90b:448c:b0:3bb:f583:be05 with SMTP id 98e67ed59e1d1-3bbf583ce0bmr13820995a91.40.1798552907386;
        Tue, 29 Dec 2026 06:01:47 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3ba0f1dd4a6sm54299221a91.10.2026.12.29.06.01.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 06:01:46 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Simon Horman <horms@kernel.org>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	linux-rt-devel@lists.linux.dev,
	netdev@vger.kernel.org
Subject: Re: [PATCH net] net: count qdisc transmits in the tunnel recursion level
Date: Tue, 29 Dec 2026 23:01:40 +0900
Message-ID: <20261229140140.755-1-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <sashiko-outbox-291283@kernel.org>
References: <sashiko-outbox-291283@kernel.org>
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

On Tue, 29 Dec 2026 sashiko-bot@kernel.org wrote:
> Does including qdisc_nest in dev_recursion_level() leak qdisc nesting into
> xmit.recursion for lapbether?

> Does returning qdisc_nest from dev_recursion_level() also break IPv6 PMTUD
> and IPV6_MTU on VRF devices with a non-default qdisc?

Yes to both, from reading the code. v2 leaves dev_recursion_level() alone and
adds a separate helper, which only the tunnels use.

> Does raising IP_TUNNEL_RECURSION_LIMIT to 8 on non-KASAN builds break
> tools/testing/selftests/net/nsh_gso.sh and loosen software GSO recursion
> limits?

Yes. v2 keeps the limit at 5. 8 was also too much for the tunnels: with netem
and bridges, only 1.6K of the 16K stack were left. The test cases of
nsh_gso.sh pass with v2.

> Should net_tx_action() also update qdisc_nest around qdisc_run(q)?

Yes, v2 does that. The number of tunnels that can be nested is now the same
with a qdisc that defers the packet.

v2 is "[PATCH net v2] net: count qdisc transmits in the tunnel recursion
level".

This was tested and written with the help of an AI assistant (Claude).

Thanks,
Minjun
