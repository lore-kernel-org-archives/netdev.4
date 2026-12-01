Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796154609;
	b=wNi7OCG1WM/Lzbuonv2XlU3Zpq9aiIeZUS65J6nzW1GZxqMFKOCX6W5Qd7jjeBQlncwz
	 tjfVA2dVp+jfQIv0RowW7VEo/+MiGkUmyEayJ3SWYG19Jw4Fmb56cjjGmAh151pImcDTE
	 vKPUduk+cIeHqhcWN4kSc++r7GXwkow83U5bD/73BxEF1J+3Xb1mRDqQIknCryjJt207n
	 WZaAKU+QtiW0Qblg20GZnm1P7i++yfpp6SzI9Ztg4KcwtO3Xf3hDX+eyBzFuj5/MphkQg
	 3aqMUbR/ak3X3DKDq6ADUqN6zssaiHjXTTo3mYtLFhL52HZeOwykpsg4RPHFhp505IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796154609;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=PMVVjLE27w8ZwSKgfY0J9btsTfc0K8CbnclJ31FSUMM=;
	b=pxfCcoJranGrE38enCt347vtCSMx9xyNXqoD7/VOqSVzjyCnv46mCSqUFWKFjN8235gD
	 N1uzQxHq+PsiAfUjN1leed8AyZmT+Cn7tEttla9OVKPUdcBxrRRWpNBlBlTLnK0Fh4z7u
	 z2P3st7VqHrlWaARQ1poFxEPXvcqapmouFwBv31ZbdriDteDRGoaWAKQmOHQ7YxPxR5zw
	 i8U+QZvM7BZYh+870whHSSdfXTmdcvtNNMY7sFQY2dpxXUmi1BltsptO+wCIrz/h7btP8
	 z3vxmM7G6OzG5SzJ977aBcr3G1qccc+SXEYmsVIU16gSdmBnN99phtsP7+h/+LJawBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U1GfJ0lv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B601A606A32A
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 19:50:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U1GfJ0lv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B7731F00919;
	Tue,  1 Dec 2026 19:50:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796154609;
	bh=PMVVjLE27w8ZwSKgfY0J9btsTfc0K8CbnclJ31FSUMM=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=U1GfJ0lvNmI7IExaDSRs9c74Al+ioR3BBjzGCRVIXJI6y7+SHwBBRMZPk0aWQi2QA
	 pqX9cqT8aaTBaIS/iF5mjbaEZNRyNtUq9xBqy+uBZ//M1aQNlgJ+QSEbPbxSDM42bf
	 xN6iQ7IcgMOF0nXl8W5tj9n22jsyBAw0im9JSOooPU9E0bqKQCecmcFrrvZGGWFHsF
	 /DPPcvtpTXSQMDTEhsp04oh7nye6JroCpkZlxxbdDHK3mmY2MqpSRf9KZsYTc2y5Bf
	 We7LPSBTeKYrHJkEckl9BhNeTzn6g8AAVpXSKbaYOic0jtaduaSFBxkPLYTKmA5U0W
	 OdxbsFyWK4/uw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 71724380821E;
	Tue,  1 Dec 2026 19:50:09 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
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
Subject: Re: [PATCH iproute2] seg6local: accept lblen and nflen in either
 order
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179615460799.972312.4172963214151354104.git-patchwork-notify@kernel.org>
Date: Tue, 01 Dec 2026 19:50:07 +0000
References: <20261124225227.3795875-1-dave.seddon.ca@gmail.com>
In-Reply-To: <20261124225227.3795875-1-dave.seddon.ca@gmail.com>
To: dave seddon <dave.seddon.ca@gmail.com>
Cc: netdev@vger.kernel.org, stephen@networkplumber.org, dsahern@kernel.org,
 paolo.lungaroni@uniroma2.it, frank@dressler.pro

Hello:

This patch was applied to iproute2/iproute2.git (main)
by Stephen Hemminger <stephen@networkplumber.org>:

On Tue, 24 Nov 2026 14:52:27 -0800 you wrote:
> The man page lists lblen and nflen as flavors attributes in no fixed
> order, but ip only accepts lblen first:
> 
>   ip -6 route add 2001:db8:2::/64 dev lo encap seg6local action End \
>     flavors next-csid nflen 16 lblen 32
>   Error: either "to" is duplicate, or "lblen" is garbage.
> 
> [...]

Here is the summary with links:
  - [iproute2] seg6local: accept lblen and nflen in either order
    https://git.kernel.org/pub/scm/network/iproute2/iproute2.git/commit/?id=e7a9ce923a2d

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


