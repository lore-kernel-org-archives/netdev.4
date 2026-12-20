Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727353;
	b=kgrEABLDP+iMLHIrVvKv2FLSsycTTdAB2HD4VINwiSyZAWr0O2OtWRHM487RI7zV4lZv
	 8U9o43fE56/bcBC4TwZGpn6i7uFbgMIRCbLcqOpjH4FQJ5MQQKY/OGO7mw6xhoGRrcrbU
	 +HFoC6kfIKSyD9d6IE1iF1WChtMDGS86t/ZmYqzcIOBWqerizufYYCKUx54g+LOsyy8kC
	 DZXtHFbYXX4SZnE0V6pZMWlrAzRLTuJ751iB53mX2yfizimmWbMjjK0PfXAopo3fuch9M
	 6X6CJeJONy3JOxAQ1HECTg+CdKMaCPRNMrTYKXaCcUg11okMd3kSMot/6wSQl8wed9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727353;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=JUP2HR5sOoEja6lOEq+MXQ5ImzIK59dJuwNbJ5+/dKs=;
	b=JN6NP2yzsOtLyuTkbOt0/gFX2VYxsxTPtuLCkYub4c3+EII/tGbZkz9Ga0paJWkR9kH2
	 Sc0iyHPSAx5Ho0Ul5pH//yM6sS1PUgDgQxiR5PhOU5IB8hIgoKZeIopbxrLt9aUUwVXMM
	 kwDqCKhLpZ/qTw1JUFND90HkdHN39jx8CNH27HbqIPDBvt/2w3oEFkq0yN2vcyFL9kKpi
	 JFo/K+0S7eZFRvkuQYcjeZbmUd1gH3tEnhJ55Z1+J1+j9GvkGs3QW4J/wYLkZHsZs01pY
	 AyCY+2a49UeKxuH16tEyKaIReeHxNwBrGJWTw1VMtlmNjiztnjP17ekvOXarOzQJnJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=os0FrO9z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66B36606A33D
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 00:42:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=os0FrO9z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 564D11F000D9;
	Sun, 20 Dec 2026 00:42:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797727353;
	bh=JUP2HR5sOoEja6lOEq+MXQ5ImzIK59dJuwNbJ5+/dKs=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=os0FrO9zUittLp+E5PDJeLG0Ji/P2jSZnlxHc+K6RYB55cRKNdw1N/A51hSchDAwV
	 AJCid1Fdf7HyZcFeMU2sJuRErD6XAttE1JShOq/bvtpM5svzGCsFVzCZ/TC52wp3fJ
	 r9JqUaqHazr+TRNu/SV3Vs/plKz9x2DWDRrP+rRlguNrWSfIBuqMCamSv59yJT7vQW
	 CrigHrE+jTu06OUb5sqXCSDaJ1e4lgzr2qlu3iLCAnDragBERzaTa3xVkcTN50I2HF
	 O2l9KlyZP4MTIQIJpmkJU7uGWPP/xbaMfa1dEpKK3ZhYpg9aujS/eik0ANX2+hvt3k
	 uD4cKjyy8NGXg==
Subject: Re: [PATCH net-next v16 8/8] selftests: hsr: Add test for the inline
 PTP header on HSR
From: netdev-bot+sashiko@kernel.org
To: bigeasy@linutronix.de
Cc: netdev@vger.kernel.org, j-rameshbabu@ti.com, andrew+netdev@lunn.ch,
 danishanwar@ti.com, d-qiu@ti.com, davem@davemloft.net, fmaurer@redhat.com,
 kuba@kernel.org, neelima@ti.com, pabeni@redhat.com, praneeth@ti.com,
 pratheesh@ti.com, richardcochran@gmail.com, horms@kernel.org, vigneshr@ti.com,
 willemdebruijn.kernel@gmail.com, daniel.machon@microchip.com,
 edumazet@kernel.org
Date: Sun, 20 Dec 2026 00:42:31 +0000
Message-ID: <179772735193.3147.17215386963927773157@kernel.org>
In-Reply-To: <20261216-hsr_ptp-v16-8-4e49015e0e14@linutronix.de>
References: <20261216-hsr_ptp-v16-8-4e49015e0e14@linutronix.de>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] hsr_ptp_test.c needs packet sockets: open_socket() calls
  socket(AF_PACKET, SOCK_RAW, 0) for the HSR device and both slaves.

--

selftests: hsr: Add test for the inline PTP header on HSR

This adds a selftest for the inline header that the HSR stack uses with
ether type ETH_P_1588. The test sends four sample PTP packets through the
HSR device, requesting port A or port B, with and without an HSR header.
It then checks that each packet shows up only on the requested slave port
and that the received content matches what was sent.

> diff --git a/tools/testing/selftests/net/hsr/hsr_ptp_test.c b/tools/testing/selftests/net/hsr/hsr_ptp_test.c
> new file mode 100644
> index 0000000000000..64a75d766a338
> --- /dev/null
> +++ b/tools/testing/selftests/net/hsr/hsr_ptp_test.c
> @@ -0,0 +1,496 @@

[ ... ]

> +static int open_socket(const char *name)
> +{
> +	struct sockaddr_ll addr;
> +	int32_t fd, index;
> +
> +	fd = socket(AF_PACKET, SOCK_RAW, 0);

[Severity: Low]
Should tools/testing/selftests/net/hsr/config list CONFIG_PACKET now that
this test depends on packet sockets?

open_socket() opens AF_PACKET sockets for the HSR device and for both
slaves. The hsr config fragment currently contains only:

CONFIG_BRIDGE=y
CONFIG_HSR=y
CONFIG_IPV6=y
CONFIG_NET_SCH_NETEM=m
CONFIG_VETH=y
CONFIG_VLAN_8021Q=m

The top-level net/config does set CONFIG_PACKET=y.

On a kernel built from a minimal base plus this fragment, socket() fails
with EAFNOSUPPORT and raw_open() returns an error. hsr_ptp_test then exits
with EXIT_FAILURE, and stop_if_error() in run_ptp_hdr_tests() marks the
run as a FAIL rather than a SKIP.

This is unlikely in practice, since the common defconfigs already enable
CONFIG_PACKET.

> +	if (fd < 0) {
> +		printf("socket failed: %m\n");
> +		goto err;
> +	}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216-hsr_ptp-v16-0-4e49015e0e14%40linutronix.de
