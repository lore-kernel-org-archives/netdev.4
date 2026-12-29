Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798564558;
	b=rrIJjNFC5p9LgeKPZb8R6VRJd6zDGbDB+BC8wb/vI25bfVqrSDnJJQyTOLKOmYDAhuca
	 GG+f33SYXPTx3g4dTKfz/HM5f8wf/s8xwGlbfkk972nz57PmS9FMv7bBTwecs2CBqABFR
	 ML9tGognvnFowCTJZbYPcGBq7q4tI1dwtJe1j+oVB/5lho8I1PtToW+6Y/pvjH0YvUyYG
	 a8FnXu2IjaOTAgbRG4srvWybfe4v1Gonf1HW2AwNvewvnpypmmd/hsmaPOFT2qYVbppFM
	 gWAER0cZNtlxXKb1kTiNmrBjKCPFcU+8gVDKk2k8qLVcB/AceiPMBrjaHKnBxhNgPNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798564558;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	b=sjNyzgLcJZXIwasA/2oG8JgeUJkDs4OUDdyGFG02DF8n/d+fFbnJux+wotAHvPK/J52W
	 dEAsnnwHHmYcXoL+B7czdlgOZ63WqOgii+8T9WoeXjqcz1pZ4IVPO93kNq0Ar5XcOJVli
	 I/23aseZ4JzsD9q+HWdIsuy9tX45MbkY6b/Fy95oTF09F+VrSlIySZi05zbs1cCjJ59Qp
	 YhNXRnL93nKTWB8jHhhoJmrXAYdTL9ibR8BWAXBf6KEPIQbJVi4cFvoR46WarLCVm4q/G
	 NPvfLtQtBsTyMzTnpftcSI5Zj29T2tUpa0icxYJYljjHDauImoLlLeodS7dQMEnh3jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a921AlXX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 855D3606A31F
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 17:15:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a921AlXX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5ED01F000D9;
	Tue, 29 Dec 2026 17:15:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798564558;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=a921AlXXRLo9ZDOYX5W10I77SQU2xMFNAATSngbPECAg2Q7L0bC4t9Hg8hMT3+fA6
	 mWiuRgD2Ajm6zyt9gcqSYCFoMxwBHaiQXC+TYLpuZK4Yj/qSMTR/XznSZFk0rvLv9Q
	 tbDhnBXSb6s13aAmmJ4vwcdiKw8DWuDul5sXCDmsaNY0kKDuC2QNfDikkeeGubt5NH
	 k7Cag/BJkpqR+LC/qa411nLEDR2zE0d+8NDgV62+ltaWb+MYBOX9MKfa4LYxbXQbmb
	 DvcIFebGIUOfh5YyMrEgdeSIBoht5qRAWVb3otWbIt0yOC9045oKC5ynzNovrnytk2
	 g427yNZWKbmrw==
From: netdev-bot+sinfo@kernel.org
To: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
Cc: sridhar.samudrala@intel.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org
Subject: Re: [PATCH net] net: net_failover: accept only the primary while it
 is present
Date: Tue, 29 Dec 2026 17:15:57 +0000
Message-ID: <179856455728.3287.2296865172284939785@kernel.org>
In-Reply-To: <20261229171021.2457527-1-harshit.m.mogalapalli@oracle.com>
References: <20261229171021.2457527-1-harshit.m.mogalapalli@oracle.com>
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

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
