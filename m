Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796192053;
	b=BNDV17FHSXDvBIHyK2TV5eNyoadlNlN340c89nb+zxRzGCSJajPKlX1PUicq2io/qpbd
	 8NZ5358VyQGwZ5FWWr35+9qQ6wLZOdGjl4tdYKc4nhiAGnEv4fq7Ow3g23HWBkFyFEBa7
	 1Er6TEpMs/SklAv4VQZkz8WBOIiLt0ATORptRjp1+7meVDr1BtY9tiqMRFVNX+e2goe1q
	 Mh39KOk0bhp1z7v9fUZTlDUZB6VDBl2budP2yro9616l2Jttc7vz57by2UzV9SgHIMCRD
	 LCXEmIFyjyyZ15maKaCDrQ4N2IEmLpyR5OGevPCWJfQDuewbNCzVgExq9BHGffBTEzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796192053;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=PKO3AKoqYnDXaq1HlO9QSvj6/HkEZaxRvYkWO2DnIs8or6mvoj34u6sdrS1tyvEPTIIr
	 UdJ+i72ZMbKoSjnaHNYd0QYM7Jwc+c0YyVlWzGSBZZW6ecbtT8WgjKZB1Gl2aF5HMC9il
	 IZz91UPNgd//SD7h9gVu76i4dVY5fqn0ljbnr5JRhFtdIzkTcc05efpMbFuGm5bAi7k/N
	 b4ZojjnOtBR15i+G6y2yUEMjI4SQbGkLHap5fAF2rTP7f1HzeoypS2BOZX0egOAt9dGAC
	 i/pvgjj+mQOQjQHqLPKEnFhOUtoPJ+Vtt8BdcqTogsqipeC3/7HYcy3gFm6guurDFag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SGH8wiYp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 332C5606A323
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 06:14:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SGH8wiYp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF2A91F00896;
	Wed,  2 Dec 2026 06:14:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796192052;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SGH8wiYpuCsjAjzL8ggqoqua+CtkHW54V4vYP7Y/osx4e6fBXAgOmvrVFgBJ6b3qT
	 LWtUvBG/S0L+4SDud9t+3EYE/7zJRH9I4PbIqt20vI14AQW+EOd3v/B5MKtshDqqmp
	 yYjVHRQPSaPvNhQTEZqgeqtMOOX2zwG6oUVMjjGnnqlktTIxZclimq/IA2l3cV1yrc
	 vE4oFfZdMd7A4wM1gRzqd/vOudvwymntLFGOy7Qqk/BP17pA06mLw/3G17cMnTNf4J
	 c/2nC3eq1bF5ORfoDONU31lKS0yM2Fvvn4Car9FSHBJxz2e0i/UtXXHDp16KXttMrB
	 x3nYI3Lr8zsLQ==
From: netdev-bot+sinfo@kernel.org
To: Ren Wei <weir@nebusec.ai>
Cc: netdev@vger.kernel.org, dsahern@kernel.org, idosch@nvidia.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, vega@nebusec.ai, caoruide123@gmail.com
Subject: 
 Re: [PATCH net 0/1] inetpeer: bound the peer cache across network namespaces
Date: Wed, 02 Dec 2026 06:14:11 +0000
Message-ID: <179619205145.3305.7611800569037378060@kernel.org>
In-Reply-To: <cover.1795767225.git.caoruide123@gmail.com>
References: <cover.1795767225.git.caoruide123@gmail.com>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
