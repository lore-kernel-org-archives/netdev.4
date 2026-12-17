Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797539660;
	b=qgf/mp22tFuR214aYFPeFvj0HjN1y3cHrd40GK/+5ui/VW8bePdRq4GOICAhE3BsJDWx
	 q+/LUTd/DT4Umg6GQAgKLNHCAMRD1fvgXw1H29SxpZMKfEgxq+By/Wk+ZDalhUB5+jZOM
	 E+5LFiRTheOWmvbviXqaVrfI9e+9YufyKhBKHmrRYcH61RBWODXpnVvKpjGLQYneUJyjy
	 x58xJ5CbXLAaomCwleBRBsdpSru0CANTiGE83wbxq+u6q0s7PRiX6YPLZRVGG+zDiUUAu
	 xja2bLTWElc5oacbdRIwghl81pb1QSrJfOSPd/2mqwtp+J4vbOk+O1Jytl+d5idylng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797539660;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=l9zYy9TdD2nmBBi6YQUmLD+PxPzpnPgO1wNVUqHy5uf3rfCkO4RT/N+n5GYUzwtIn+RE
	 oZ+L3oa1Y0SO9RRr8kejDQ7Kx/85xvX/dmM4W4lshILcU3j7YwEMsoXzTiSwwAqL4j986
	 u9t+7JFPiFkarDTVB0aIZHidJm6rFjpoxTYTkah5DFaKde71QaGc/Uabe7LQ9jWUY7FbI
	 3ehqfryyqhBVJaHcmW2q6gLoOKsjhMVZ/+eAsts0zgu7nKBPEcYgyvgGab44RO0lJ1r5z
	 2aRCweq2aS/i8Ky/0ifBjDFp/ArC3JvyyImmzA3svM42MYc69Xrh/YmiW2G+0AXokHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QfhDkbZ9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3995A606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 20:34:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QfhDkbZ9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2AE871F000D9;
	Thu, 17 Dec 2026 20:34:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797539659;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QfhDkbZ9M28KU43sMWB0FILyXIIGzSLeX/X46xkv5S+nCBYGO7Y9a6pWYj4zfqBep
	 RhyhW6hi28qYgSZLECirzfRR4wnxJXRyc5kLNzOHwB87uM31bQx92KPNknPCPU9ehA
	 gSPtSH+vVQ49xsWKUJetGpowXH8BaNDpCkfC9SPc5zcejHlHv4Hctcgc7/4hc1i5Dy
	 wzMCxGm6wmboIOU4r4vCp156TpcFznUx6XXFT/RVtmtzQoV8kGPmib2g2LthpOwFfO
	 406qXVeIlDxGNc33Wg7JF8cwmNqegp0zLd3oYYYeIKexW3bxlZcOp72j5PBhHwuXST
	 Vq9KPCJJssd6w==
From: netdev-bot+sinfo@kernel.org
To: Beyonme Devnak <devnakx@gmail.com>
Cc: Toke =?utf-8?q?H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
 Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 netdev@vger.kernel.org
Subject: Re: [PATCH net] net/sched: sch_cake: initialize cobalt rec_inv_sqrt
 in cobalt_vars_init()
Date: Thu, 17 Dec 2026 20:34:18 +0000
Message-ID: <179753965868.3303.2660577048787623124@kernel.org>
In-Reply-To: <20261217202748.8783-1-devnakx@gmail.com>
References: <20261217202748.8783-1-devnakx@gmail.com>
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
