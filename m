Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796656257;
	b=tSppnrZtVJm5+gi8llKxFJbGrzhACh5C4QIYUg34THvoazq5igzZdrGPTPHnH3BPynmW
	 OnmJ7nEh1OWFyXOqZCc5VzgeVauDN8xTYqhe4MudINhfka9PSdLlKCaA9L1chD5XNFKDW
	 1ifKpnji7zQ21Tq+QGR4H78gEZcN7oOdRTiKFJbBl2PHGzZHxNK1tSz5LOI0QlS2AhgQu
	 CyCTp0L/l889bOUAhObulMtsB45FG1MZECU9XfoYY/F2nc/SRjxQ2W8DxRzhrM5lY3DGV
	 4TCSraht4JVq+9KuB2W5dz49/ucRiAUeHgfmivpB4dM6zL8k54C+JiXIDckp69/RrLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796656257;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ubiE7qUyw0CJiEphvk8bh1pNW1WpV15VgqVxcGcpGS0=;
	b=Y0APxObOnSq9rKLedsATzrM1g+GQ1unRm0/gZWy1s0Qb+1h3hx+K+fL30fQvZzwje9+c
	 k/6AAjMfC2Bgbj7qPINwZKMIPN1wokB+AVd+bhCWUjFoMp/FB/0NdosCPi4V6TPHWOv0Z
	 QK7bhXGvEgSwfYFa+0In54AOMZREtHakM0h7RIQbq1wMg0FX3Ri+IiyOpPQece00TgJW1
	 0dGsQahJ6COtXVG/tScGqxFpLZpmHRZ7cPXWjEab4s+pFt5pg1XurmdMm5EoDMib5yUB4
	 J9dBLbT0NcqL1uygWY9bLhn6Tw8xiLDYWsmN6+68wkQEmjrik4sfTa1wpWBbTa/1AjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ieee.org;
	spf=pass smtp.mailfrom=ieee.org;
	dkim=pass header.d=ieee.org header.i=@ieee.org header.a=rsa-sha256 header.s=google header.b=cRnilbT7;
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25A3C606A698
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 15:10:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25A3C606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ieee.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ieee.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ieee.org header.i=@ieee.org header.a=rsa-sha256 header.s=google header.b=cRnilbT7
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-86156cf8a7eso3300193a34.1
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 07:10:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ieee.org; s=google; t=1796656255; x=1797261055; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ubiE7qUyw0CJiEphvk8bh1pNW1WpV15VgqVxcGcpGS0=;
        b=cRnilbT77r1JrdhAmdJBaP8TwSMmWAjeikmDrkni4hlOBM649ceTTLBVGlNuGXMu0o
         cj/VVPuk2ZpJR/1EBXVF5iQwhDKG5FXj0n2Bdg5lq4aOw6hnNuPVewaoRXi74sUVosWW
         a32ALF+zf3glYn2TonP9akF1jqCO40wOmwd5A=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796656255; x=1797261055;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ubiE7qUyw0CJiEphvk8bh1pNW1WpV15VgqVxcGcpGS0=;
        b=cNKGtYKY33VEXh9p6rJm+Ii5wjcPp5Gnd7HHs0yEsUu13grBp3wUH6Kv6nJQma8ZVo
         XKaBE51WHC6BACkkRA+3pY6o4ogoQdBK1dB7luRSsp+iAK4AlWEooRCo5kRHUpz1Oonc
         VlQsHClIkB4QIOyXWODbItVSg3q2wQAU4gQF93zeq5OZ4+InEKSTDWA0Ay2LziRWuHlZ
         W8O5YzTQBtvWl1QKBiPeZ+nOK6iXhbVm0n9VuXZ0l4N3soXgohwpv9qC4zv/DGr9A5BK
         wC2rS8BJqtA1SBWzZCvW8j/eAmUaFxjXqkCUqVKJrhsgFLxoTf/DnQOLpZEanS8HTNvF
         dcaA==
X-Forwarded-Encrypted: i=1; AL+hErG2tHG5EV3LJjNXSYadmfhas3pZt+LIgF1jiRowg6F53Me1DzFF/kS1oOM38RZ6ySs8oUEgJYg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+9MtuOQKNx09VA9YFut59zSC+mH5HgohdlDG9CteQ7iM43zDo/
	grEiPfyFIrj7I/uSe5y9vpVxM2fmradh93lvRbkbDWCDM4z3yu7GBs0CN3louUD5kA==
X-Gm-Gg: AZFdTZdVASVK8QoBKRwho1ZWfAQM3EXI4EDCnHtdAdyOi2RAw15OzA78xcKwO9yb8IJ
	6mYHW24+Tl9LZQPadNFxGK2U8tFFbnKd4IlCTEO/Zb/HBf0/Rj/n11+F8Q2Z6U5rImBZQr7Eydg
	VQQ47GTcM4lVSiC+JJvo7uPlHRxz+lGmYGcC41Tx8effmhVDCK5pYNg3p+TvEP+HeDHFwAzZF1T
	Zak1EQSqs4hT2TpUokb/EgD0UJzgoaiJ7JmU8sU2TAnFDCnfvKe6DAgDIiLoqI6EJVOirNp+N66
	aqRRykGsVT2VQ+NUw8NcckMxuE71S6tvb+3sqH99Vc1pZTP9Q3RmhP4Cm7Kzkzsssn9hGPF3p+2
	tDugzw9fHsS8OXPf4hB6nyhzrGUzUMEi8Zn9hdK0Kg9EuRXdvEtnJnl3u6EvRMyAbf5Yqwjf/cj
	JwjkWQ4ElvfoY1pCKEm1YqRYjoxVja3zp3WeIDJ6bklZzKrbOrCkmWBOeW171AC1yrn5YRLPyjO
	YulcRMEeHEshhfwEbfQtXatXKgJCAZ2NWIWrcyDmjN8JtC05YvPVgeXpM50dmDgnpR7oZbTFqi4
	ztt7sNVOyu2cyDTtFsKls7vvmw==
X-Received: by 2002:a05:6820:2227:b0:71b:cfe9:5ec with SMTP id 006d021491bc7-71bf20616c8mr6510159eaf.27.1796656255048;
        Mon, 07 Dec 2026 07:10:55 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.googlemail.com with ESMTPSA id 006d021491bc7-71bef0ccbd5sm10202890eaf.5.2026.12.07.07.10.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 07:10:54 -0800 (PST)
Message-ID: <e2d04315-696f-4a13-bea8-f6f2ec174e4c@ieee.org>
Date: Mon, 7 Dec 2026 09:10:53 -0600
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
Subject: Re: [PATCH net] net: ipa: ignore BYE for nodes other than the modem's
To: Murali Krishna <muralikrishna2444b@gmail.com>
Cc: Alex Elder <elder@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 netdev@vger.kernel.org
References: <20261207034316.310232-1-muralikrishna2444b@gmail.com>
 <c01c9748-a7c8-4c24-816d-540095beb7c8@ieee.org>
 <20261207145119.407849-1-muralikrishna2444b@gmail.com>
Content-Language: en-US
From: Alex Elder <elder@ieee.org>
In-Reply-To: <20261207145119.407849-1-muralikrishna2444b@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/7/26 8:50 AM, Murali Krishna wrote:
> Hi Alex,
> 
> Thanks for the review.
> 
>> Is it actually necessary to verify that the family
>> field is AF_QIPCRTR?  The existing code assumes it.
> 
> The sq_family test isn't checking the family of a received message; a
> BYE carries only a node id. It tells whether modem_sq has been filled
> in: modem_sq is all zeros until ipa_client_new_server() sets it, and 0
> is a valid QRTR node id, so sq_node alone can't tell.

OK thanks for explaining, I misread your code.

In that case, either:
- the client handle has not yet been set up (which can
   happen because the server handle gets initialized
   and added before the client handle)
- or (probably more likely) the client handle *had been*
   set up, but got zeroed because of a BYE request on the
   server handle

Since the first case *can* occur, I'd still say you should
technically still break this into two commits.

The first should return early if ipa_qmi->modem_sq is
not initialized.  I think it's sufficient to return if
ipa_qmi->modem_sq.sq_family is non-zero.  But there
should be a comment explaining why this could occur
(the race between setting up server and client handles).
This is a real bug fix.

The second case above is more of the gist of your fix.
It should also return early *after* that, but the reason
is that the BYE is coming from something other than the
modem--and a comment should explain that.  This is a bug
fix as well, but it's about the way the protocol works,
not the initialization state.

And I think in that second case, the modem will restart,
so things will get moving again as they should.

I didn't know this about the BYE messages, and it's
possible I'm still misunderstanding something, so
if you think so, go ahead and explain that...

					-Alex


>> Please, either:
>> - Drop the first part of this if statement if possible
>>       or
>> - Add a new patch that returns early if the sq_family
>>     is not AF_QIPCRTR, then add "this" patch to return
>>     early if it is not the modem's sq_node.
> 
> I don't think either works. Without the sq_family test, until the
> modem's node is known only a BYE for node 0 would reset the state.
> Returning early instead would ignore the modem's BYE until
> ipa_client_new_server() runs. Nothing in the driver orders the
> modem's INDICATION_REGISTER request after that, so if it came first,
> indication_requested would not be cleared. That's why v1 keeps
> resetting on any BYE until the modem's node is known.
> 
> So I'd keep the test and explain it in the comment. In v2 I'll do
> that and shorten the description as you suggest, making clear that
> "that state" means modem_sq and the three flags.
> 
> Murali

