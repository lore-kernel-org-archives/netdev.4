Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363193;
	b=S77u7ednSKkoDIWDSckUZyCxwHSyHNCwLvbnh5x5dfruZ1dgOQvPcK1ydMPjs8tDvU77
	 7PArF/Ejry2CF/+48OTIMjcYdRDyCqNDzysb3jcSkOXQ/VzJJaKXcDYK4Y8Aeg00geTEX
	 wpdCKETpODiE2AfNQu2wUkIJucdmzOfGeh1KDuEYfLC1ZrzTS8Djn6I1snuFR1htSlgIb
	 jXTwC7FjyqsKzkVFT87N5nHzUAEWui2yuI1ejw7L5SmglQ2NJYG28mw0vP+6d521Z56Qc
	 fSjg2QcRUBEr4K+rExj5f6uN6YjvgtZndJ8eMg4zidfpHAQlEvZ05s5pf94y0AoHzyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363193;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=TTg3IRdrFmxsTo4QG1fZT3PVZIAY0pTL/UnibG9H7Vs=;
	b=01p9CKFY+UsIiz7IG2ITlxK6RPIx4HU+HYqvefu+ocYtnxNsK006F4W2rQ8eDJ9Wovou
	 CpHbbs5UmtCOqW1g5WQwiTQzpi8CJ7jSXoN++F2C7Cmnw/78pojKKs5eD0UQi3eXQapRN
	 R3HQ45UjKu2N59taiABnJK6Wy7qFrwlnY+8QMVoLiTjc2HdglysLdXYPD6gE7wdedInO5
	 QI5FfQrb+Q4AfK89B4oYO+MU4q3z5xe8wGvY/ujR70srPZ/qbnRPkWAHA/gzgQGCbFPbt
	 wS1vsoSDAninb2mpez3NyirH03PJ2EWDSWVWfpm7SxLy/otgz9QQ2WeDAF/luuNDbBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eJ0vy0Aq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65376606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 19:33:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eJ0vy0Aq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11D5C1F00936;
	Tue, 15 Dec 2026 19:33:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797363193;
	bh=TTg3IRdrFmxsTo4QG1fZT3PVZIAY0pTL/UnibG9H7Vs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=eJ0vy0Aq843tMDffITnKIDTgK3WhQZybagmIoa22EmlNzNqkZlRdHSoLB99AddDFZ
	 vQPa9xyAcA4ga3fWlEhgRfM6VtXKfnLqQ4e0Mubqeh1cJ8rQ7FUout1ZzHHjsImsCg
	 aBtdyq0nc0awG4p4iGLY1nBRiJf6mVYx9EJg6lAXBdzg4Bfa47hwHqKLPmXP+NJIzw
	 5T3BdC/zMvhG4N7kpzjoAEGug7iSb0gkGaiXNDPMlPIrR+PLf034VvkqMRaW43+gR8
	 dlA+bFyWMtDPbFyUK16S081kBzfHW1o6wSofRHc5rsosHTe8WZ95pdFWbwsDXeAPPV
	 ArHg08jaSThkg==
Date: Tue, 15 Dec 2026 19:33:09 +0000
From: Simon Horman <horms@kernel.org>
To: guohongyu <guohongyu@cmss.chinamobile.com>
Cc: xuanzhuo@linux.alibaba.com, netdev@vger.kernel.org,
	guwen@linux.alibaba.com, lulie@linux.alibaba.com,
	13057616121@163.com
Subject: Re: [PATCH v2] eea: do not credit TX completions without a matching
 descriptor
Message-ID: <20261215193309.GW192805@horms.kernel.org>
References: <20261204062855.344139-1-guohongyu@cmss.chinamobile.com>
 <20261207030832.363137-1-guohongyu@cmss.chinamobile.com>
 <1796884904.186545-2-xuanzhuo@linux.alibaba.com>
 <20261210082223.11584-1-guohongyu@cmss.chinamobile.com>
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
In-Reply-To: <20261210082223.11584-1-guohongyu@cmss.chinamobile.com>

On Thu, Dec 10, 2026 at 04:22:23PM +0800, guohongyu wrote:
> Hi Xuan,
> 
> For the completions this patch skips, no: after the fix,
> num_free only grows when a real completion frees real
> descriptors. A descriptor and a meta are taken and returned
> together, and eea_tx_check_free_num() stops the queue before
> the MAX_SKB_FRAGS + 2 reservation is spent, so the meta
> allocation cannot fail on those paths.
> 
> I kept the allocation check for the completions the skip does
> not cover: a replayed completion whose id a newer packet has
> already taken. The CQE has no generation number, so
> eea_clean_tx() cannot tell that replay from the new packet's
> own completion, and it frees the metas of a packet the device
> is still transmitting. I have no proof that this leads to an
> allocation failure — the internal counts stay balanced — but
> the bookkeeping is no longer tracking what the device is
> doing. The check makes such an error a -ENOMEM drop with the
> mapping unmapped, instead of the NULL dereference in
> __eea_tx_desc_fill(). The RX path checks ctx->meta->in_use
> against the same kind of device error.
> 
> I can drop the check from the patch if you prefer the TX path
> without it.

I'd like to ask for the meta checks to be dropped.
I believe it makes the patch a lot simpler.
Which is appropriate for a fix.

And based on the above, it seems to be a speculative
change that can be revisited if needed.

Please make a note about this in the changelog under the scissors ("---").
So we all know. And Sashiko does too.

When you post v3, please do so in a fresh email thread
rather than as a response to this one.

pw-bot: changes-requested
