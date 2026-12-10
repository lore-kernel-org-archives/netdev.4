Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.142
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796885618;
	b=Hm0PbAGYn+Y6/IKWpkXxcT2UblCTF+6TuBcGjLHCov8Y9Ezq6QcgkLmtoGLlXSlI56TH
	 2EZ8G9zzDmYUlIW/MfeZ8LzPOyEipAfBkRVNF+lnYJg4TZZPSR7pMmsJHhE/5kdvrUbDv
	 h8c9cV3AxiBDLRvddfszedgdM158b6lspStQoRUOYNJaw9ijUwuBlFJmd+jdlSdCQRkqZ
	 vX89ipC7X1nSD+E/2w2wCLDsLhgSg58iZh0rt1JPPh/MzkHRthp9/4HV7OaoF0DnGtCmu
	 TwNvgPtbmq29BdvrCvxxo3fVFhCranMBlb1HkmdZT634XtgtFFwk1GZuzCmEnkCAvzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796885618;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=4B4CAJ3wvxyB6sEOgUVevgnsw2uE8rjo8iCR28262vM=;
	b=kFQs/qvakCNiRvauy/F+QjaYb6aZFKHcM4y953UvgfO9FDebXJhi5VjtEiQj6YfOcvl5
	 OROpP8bM3yCG95CfaGMlqqVAwzoXWrnRka6JUI/FB7GJMs9sMZxi7Ml5Ao8pqrpyxOGO4
	 +sTFhnXfItwdTXXx/MmVbU4dbDaX09jiwle6TCLSPF8/zlk9y7yvlg7iKOArw1YiFnXak
	 OXG18hGwY2MB1FOYWPLoTnMmnqC5OElOAaoPjJKeZnCNyLYNYW2ZpfGFByOw0Vns52kYS
	 PhOXkhi9XLnTbU/gQF2OPIe1bOtLPbXhxV/TaDVyEuret4bkqOfLKQtLbc1vFf6TRZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=mJsBKJ6t;
	arc=none smtp.remote-ip=91.218.175.142
Received: from mta0.migadu.com (out-142.mta0.migadu.com [91.218.175.142])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1E42606A325
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 06:53:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1E42606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=mJsBKJ6t
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=4B4CAJ3wvxyB6sEOgUVevgnsw2uE8rjo8iCR28262vM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796885616; v=1; x=1797490416;
 b=mJsBKJ6toexpG+7gGwfWzaexMBx4mOfctjAIfTyZTQ+/Geth1uZufQsaErgChE+VFsOzEBc7
 5hARobKU4CX6jGqPDHw80JWUFQRUaI6jUFPJ609hYpxt/E+D2svqkQ1rCk0YxPyXBRwsYAyeDgv
 HvZsFRF/tk4r7W2OYSa+DKUE=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 34796c2e8eb44c7c;
	Thu, 10 Dec 2026 06:53:35 +0000
X-Mizu-Trace-ID: 34796c2e8eb44c7c
X-Migadu-Flow: FLOW_OUT
Message-ID: <67a3491d-9bc5-4c41-b122-57fffb304ace@linux.dev>
Date: Thu, 10 Dec 2026 14:53:17 +0800
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH bpf v3] bpf: check and set TCP congestion control from the
 same name
To: Paul Moses <p@1g4.org>, bpf@vger.kernel.org
Cc: daniel@iogearbox.net, john.fastabend@gmail.com, sdf@fomichev.me,
 martin.lau@linux.dev, ast@kernel.org, andrii@kernel.org, eddyz87@gmail.com,
 memxor@gmail.com, song@kernel.org, yonghong.song@linux.dev,
 jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 netdev@vger.kernel.org
References: <20261210063056.3804754-1-p@1g4.org>
From: Jiayuan Chen <jiayuan.chen@linux.dev>
In-Reply-To: <20261210063056.3804754-1-p@1g4.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/10/26 2:31 PM, Paul Moses wrote:
> sol_tcp_sockopt_congestion() checks the name in optval and rejects
> "cdg". do_tcp_setsockopt() then copies the name from optval for lookup.
> If optval points into a shared BPF map, an update between the check and
> the copy can select CDG even though the check passed.
>
> Copy the name into a bounded local buffer and use that copy for both
> the CDG check and the TCP_CONGESTION request. Keep the check before the
> recursion guard so a request for CDG still returns -ENOTSUPP.
>
> Fixes: eb18b49ea758 ("bpf: tcp: Allow bpf-tcp-cc to call bpf_(get|set)sockopt")
> Cc: stable@vger.kernel.org
> Signed-off-by: Paul Moses <p@1g4.org>

Reviewed-by: Jiayuan Chen <jiayuan.chen@linux.dev>

