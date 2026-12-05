Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796455423;
	b=qYbqilDqdxPAxMI0uB+vgPnJzJQxF1bdojsDVaTtd6ugU5gxo2hEhwfW1Zd73c+TIUof
	 zRTQOptQXgUJbzZQU3QA/F6JlGljgOiNku4r0mGp+wi6ctmieyqRNHjRLCuTGWmR8q4I/
	 BmNwni2h+KPrKK+/vwSGA39iWScVmOU1FqxQ0ud8WcEEAT573AR3UEyZ1cRJAJaoauLMX
	 7Ppl0Nmhi0P+UlY0qKrTR9BBpDCanPEDyD5+OaZgvbpr8DB8oF4tpi6WK4CzhZrxa0YN2
	 WX7okPXw4KNYhCmIel2Cac2qd0N8YsiN9sbJOEH0zaJdrOkDHR9YWAynWfa5Pa4sAyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796455423;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:Date:
	 Message-Id:Cc:Subject:From:To:In-Reply-To:References:
	 Content-Transfer-Encoding:MIME-Version;
	bh=bReBptv1/dABA/AT7RySs5saz0M7GmHXHoS/M6R6G38=;
	b=DI688/rxDuz0Ap3FUb1qB5f443mwuQXOMMrhuEWDkVa9ierv1TrQO+DJFiaXJUp16kfK
	 tGvOiILSoVyTXHdlJfMwIK83ZXVOy141B1M2PuuOrv9HyHOyeufChMknCgUqvNutMzxOw
	 KDL/tU8XgtOTuR2xEoNHM6MkzKNh4oWwOdbuITsgrWoRydwgZYNceCNEWc8Xmj2YOaZiN
	 ktMe9QWUEkCvGWLBtmd8i4fczrt0xAQTBlvE1Dww1qt/8lGeEbPNT+RirGeXRYxmGXX2k
	 9Bm+l6rZwBLAspFVkOzNdMRF16XEofWFxy/iAwBoo4jYlaCCu7ZISL+eAbmTmBIpr4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FhHXPn4p;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2668E606A332
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 07:23:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2668E606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FhHXPn4p
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b405d8f1cfso989908a91.3
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 23:23:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796455422; x=1797060222; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bReBptv1/dABA/AT7RySs5saz0M7GmHXHoS/M6R6G38=;
        b=FhHXPn4pT4uI4/OjQjcPjGVzHWMUIL7/825QKUY6yJT/EBs1q4mF4qNEsVB6zdejoD
         u3XP/OLmZgp0+tOvtmQnAO/LAfABXQE02fyuoNRTMOoAhDkZs+EQmO2N2JEjYk4zM28J
         s2VlbAGBwxxYhuZopGH2/7eQMysXEVC9zNE7kvGeckFon4KZOBqrs/QWx0bUzy0SpsEr
         cSb7hkNRzdlOJCQuJz/5lDeJ3ewnzuRj5ZQVb2vaHFAHhy9jwST2cZGYrcybhGamaNHw
         suwxLwDOhiWds4t6T9/nXFI0TMEwOgGWcNSXD4iuSMraSTiHbhn8gqyQSJED+E79YW5m
         4xEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796455422; x=1797060222;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bReBptv1/dABA/AT7RySs5saz0M7GmHXHoS/M6R6G38=;
        b=UWCa9xE1KPxZ40lS6gRlkx2oR1qkKTg82S7iII2M+VtLc/TmpG79g3xfRvD9DxJ+yG
         +II9bi1OMChrUr82OjL/LY3YzKAEgnB4NTilT00cZk0qkDJBuYmY1U1xgyIdDny1XAfc
         P242t44X+xPfb0A4w9uTcxVzgz4upgK5oxynEWD78WFFA23oD2Aua1IPyRayzJFMtLMY
         T3SxY+8FWVotrKyRmfb74T+h8z4OjvIGJJrReIz1oB1tM1YxWH/o65AtzYJyK+AsGYq7
         2JrmiqvSjk8e+Dvw6g4n5jotVPUWXnzZ5eS8SLbafiasWU14Yir8EiR6GhmnUiQrv/D0
         skVA==
X-Gm-Message-State: AB4q+uHwHXR9KTIKAsYbmMd/7f79mD41LF82BxTpZcjUTx5NvZtuAVHQ
	IsEPE7gcZVa0C+jY5/uUfIXV/OCgfKr8OzYJ3qpYK10otW+tt7SRa8xC
X-Gm-Gg: AZFdTZez1RZ753ncajexatGfF0cK5kV7trGE5QCAw8d/kr/o98WVaR2YiRWBPR3kmU+
	tyPrqLp5JZECQk7j4+GHWyDSNVPhq96P3BmoKzQ1eUsoVux7MYXsG0hPjk3fPoB+Qyet/BR7NTi
	Bsc5mJYuLo5lmFYkfurKzPio7bUQGK4jxdi6AGvb40lxPdYr4GJz2S1tIvdx3aFK4xd2IfP1y6Y
	1L7KCMw6aZKZCMqlcQjasO3iNMhFgSJrS8ALLdOalBVgEXX626T1+YT2WOiRVWAohxtcxpqvoBC
	pZgcgQ9WxGOLSScRu+QrDsPnQU7kZ1Jy/04HR+vdymMhVftqjg+4/ju4jXmc2r1cyNc84tP26hJ
	dzBTTHQgBf6X/IeSlCTmRe2//hZ334Yxul1TKD3P4lzZokvBwjUZ0+p8U0F8t94kTmKsuokGWGu
	1KcmQBncf4O7k0PF7ZA6PzbpG2eo52qIBjxDGZx/56kSwaSHEfXJsWGFxiZpPHN8wTR9a16DR7a
	+OGF4VkbBjr+QPyigHq0LNluln/6AuxqNxYT6OuYP7JiMBnUl04Gim+qf1niNdVUG58+MBQBwMx
	sz7w6QaCyi6qBuQzYS/D/cMOwsDrQqPL4OXpY5KfvgF10rJtRx5BnnVroCL4m5R6bNWtHOy24on
	taUGPJ1k6Fjns3uIceC4Q4f63r8Jkden4JOq778aF8OnBYqavobEh8APk
X-Received: by 2002:a17:90b:4c02:b0:3b0:aaa3:ce8c with SMTP id 98e67ed59e1d1-3b5e0692b3fmr3664433a91.14.1796455422237;
        Fri, 04 Dec 2026 23:23:42 -0800 (PST)
Received: from localhost ([153.61.198.248])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6166af840sm1595775a91.2.2026.12.04.23.23.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 23:23:41 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Sat, 05 Dec 2026 07:23:41 +0000
Message-Id: <DNCMARIPV41Y.A6WUDZO6H5RF@gmail.com>
Cc: <netdev@vger.kernel.org>, <john.fastabend@gmail.com>,
 <jakub@cloudflare.com>, <jiayuan.chen@linux.dev>, <edumazet@kernel.org>,
 <ncardwell@google.com>, <kuniyu@google.com>, <davem@davemloft.net>,
 <kuba@kernel.org>, <pabeni@redhat.com>, <willemb@google.com>,
 <horms@kernel.org>, <daniel@iogearbox.net>
Subject: Re: [PATCH bpf] bpf, sockmap: Stop the sk_msg verdict loop on a
 fatal signal
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Sechang Lim" <rhkrqnwk98@gmail.com>, <bpf@vger.kernel.org>
In-Reply-To: <20261130113448.1325369-1-rhkrqnwk98@gmail.com>
References: <20261130113448.1325369-1-rhkrqnwk98@gmail.com>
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

On Mon, Nov 30, 2026 at 03:34 AM Sechang Lim <rhkrqnwk98@gmail.com> wrote:
> +			if (fatal_signal_pending(current)) {
> +				*copied -= sk_msg_free(sk, msg);
> +				return -EINTR;
> +			}

current can be a kworker. It ignores signals.
sockmap is unfixable.

pw-bot: cr
