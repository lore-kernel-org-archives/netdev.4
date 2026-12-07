Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654021;
	b=jM32Ys6vbU/QbqYzG4x9Obq1Us2hcaf6nDL6RuvN8PK2RONBqFaiVJmFHucgdOTeY1DA
	 RJokqxhEPLGZHX2v3FIsYhdUhmXMystKXNo0TCVp1kQuSrNzxiQsri3U+X8vi6RjqH5XY
	 6ULO0JmbholunJXsMPtxEB6YqmEjA2Dgv6L76b96iAj9C6ryd+bCbc+SW0ETVYq8wpG8c
	 883mmgb+x1udQ+MmiU/wJ79YcfHKJVnI/cRePQnRyxPweCox/ZA7DPyWy1ISXlZGmqrTB
	 92J6wC8t00xqGJK243YQ+4l/4nP/2x/atUOqlaQJm7C/8Pl0gL4ygGA11hlClvoIWVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654021;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=CFP8Rtunp4b94pfkGwMwfQfIb/ZCEJ9CUEK2990HNGc=;
	b=FmJ/Ya9CjrkiZIP87+n7Rs/uHqIWmzK75YhJhvoAB/hrxvVk/9WGR29hKfgj5Doug0rK
	 D/vAm6IWJZT0WbNw6yvG+eECI1LDhiWVYKSaqMGwuuZycrj461iIr8dXoQEqEaBdIZUxz
	 Z82P/x5pSxb9otBFOX7Hb8SUWA4/DxFwWU6ReoIq9DduCq7l1qkUecItJRYl3AO69RGbh
	 liz/qPwpnXHFaMqSQ+U6MEucZ2Fdd/WliwurPq4+tDTqgAtrr5gGKdWjSlAzea1NyqDNI
	 61I1M4dy3QldYz569XIcoHpPppTh9EbL7/0gW4W2egxF3AKx6PYfOjausM38zR+f6Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ieee.org;
	spf=pass smtp.mailfrom=ieee.org;
	dkim=pass header.d=ieee.org header.i=@ieee.org header.a=rsa-sha256 header.s=google header.b=WbrrfXqO;
	arc=none smtp.remote-ip=209.85.160.53
Received: from mail-oa1-f53.google.com (mail-oa1-f53.google.com [209.85.160.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A4F4606A33D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 14:33:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A4F4606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ieee.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ieee.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ieee.org header.i=@ieee.org header.a=rsa-sha256 header.s=google header.b=WbrrfXqO
Received: by mail-oa1-f53.google.com with SMTP id 586e51a60fabf-490d838b425so1646268fac.3
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 06:33:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ieee.org; s=google; t=1796654016; x=1797258816; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CFP8Rtunp4b94pfkGwMwfQfIb/ZCEJ9CUEK2990HNGc=;
        b=WbrrfXqOdj5L1KKQIbyjuGqaYWotFvXPTQ95dWzxQpZmODvqiCMHNHwHgNIQiH4f5c
         H/6nfMWIGlhx9tjhEANrm7+vU5/o7MxPz+NrKOSMASWw4eX+JerBpatqSG9gXOq699KT
         Zg8ewxt96RQgaHoh6O8kgyGtVhSCGf4ohwT5w=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796654016; x=1797258816;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CFP8Rtunp4b94pfkGwMwfQfIb/ZCEJ9CUEK2990HNGc=;
        b=obXa1iyUXlw7TYtc80iZtjgKl7yw4AGpz3+VqU7lMx6uIDDcpeh9oA7KpU3EhFcVF5
         JB1c8k97Gde3ec7YgnzjsojL+0LTF1Y9Fq5bSWxwq3O+gvXBO+e2kE8c6qMvHR6lCKPQ
         PLRPw2lRfsGqNyOTv0E37Z1yn289H5rUj+1NPxeOAj+XFXESv4On3122Z2deY7a4atqD
         dglDpKoQR+6V7WKVHr8rtxYBJjh+S7vDlcy9E8c3Orf7WxWAtAEH+7MCYQcTlPlkBH/U
         eWO+m+d9hIhpDaDc9ZfgF52sR43r4VHtWP9Xgqw4+VkambY/ZvHbO+t7ix+Ifvn0V/7M
         ypWw==
X-Forwarded-Encrypted: i=1; AL+hErHSJO2Huexv4g6mC2sEhTa5rq+QbXAtCBptrkmRDAe+N41BY9TucmQ8bNvqexPmQeJ8A9qXzpI=@vger.kernel.org
X-Gm-Message-State: AB4q+uG3Z//G84Ru9vbzU5x2GAbGZ3gCo6dsx/4WeIoJrWj/RvU/aiYK
	CiSnsB97Ipu6WIG4FpDUzDwRHwMAZlixBV06yNqzGCLxBbxuGFBU3dX8aS7KNwVQ8g==
X-Gm-Gg: AZFdTZdUSXH6GSyhYTvrQLB8XPtHg/OztYwJAInIe17ahvtkia727NB0MhGktOdW3GG
	ydC/HlJY1E0MVXROgq7t34Nxgaabc7FPGa1u5IRIM+g4dJLKC/xSw2RiX8z7+cENSBTj4RY1uRF
	VGy/9qNyIbUOdf12KE2GvItiC5bBXr3aj1m/zs2krX6kg263JoADej/a3mtZFMaXh3KXp3J7+i8
	ampaB2b0lO/nLUEQlQDe1UhyFk/pGdd73eICdsobKCVbXT8m6dZJXTJ4uz5u/iey3yCdFl+05+U
	WLBJIa3DQtEc7tXKnpk0p+mEDC1dWZrhvGAtxbD128ZWvFOmojTNLCbNDX7awOJ5rwURCBcmSxk
	UFpeUzk3aLgy0rShI46d2cn1T1HNhIrlkb/3gVS2Rj0qrjJ2ez8oEWe0apgO60iF3uqbOjfvIF0
	BpP4T/ukWtw/YCBIC0K2E5iIFgkGuj8PcEPFA/IUekbMgcFVqUQkqaygWEdnd8Gt69Qu4cATFPO
	+7oSU4JKAbFom2Ksk+jmJG6FHQK/HHNGwnondmNQ8wW0i502QY2xSx3nCWdfCx1GwMyE8ilB5NR
	b+SGNyfjRyus9dIyxvdpXbZm0A==
X-Received: by 2002:a05:6808:10cc:b0:568:e61:dd02 with SMTP id 5614622812f47-57f208207ccmr9611018b6e.43.1796654016056;
        Mon, 07 Dec 2026 06:33:36 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.googlemail.com with ESMTPSA id 5614622812f47-57f1f664f91sm8002322b6e.5.2026.12.07.06.33.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 06:33:35 -0800 (PST)
Message-ID: <c01c9748-a7c8-4c24-816d-540095beb7c8@ieee.org>
Date: Mon, 7 Dec 2026 08:33:34 -0600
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
To: Murali Krishna <muralikrishna2444b@gmail.com>,
 Alex Elder <elder@kernel.org>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 netdev@vger.kernel.org
References: <20261207034316.310232-1-muralikrishna2444b@gmail.com>
Content-Language: en-US
From: Alex Elder <elder@ieee.org>
In-Reply-To: <20261207034316.310232-1-muralikrishna2444b@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/6/26 9:40 PM, Murali Krishna wrote:
> When any QRTR node goes away, the name server sends a BYE carrying
> that node's id to every local server (ctrl_cmd_bye()), and the QMI
> helpers pass the id to the handle's bye callback. ipa_server_bye()
> ignores the id and treats every BYE as the modem going away: it clears
> modem_sq and the modem_ready, indication_requested and indication_sent
> handshake flags, whichever node the BYE was for.

That sounds like a problem...  And while your description of the
consequences in the IPA driver is nice and complete, this alone
is enough to show that handling it when it isn't talking about
the modem node going away is a bug worth fixing.

I guess it's enough for me to just state this problem, because
given this, *whatever* IPA does is erroneous, because it was
meant only to handle the BYE coming from the modem.

> A BYE for another node is sent whenever another QRTR endpoint is
> unregistered: for example when another remote processor using GLINK or
> SMD stops or crashes, when an MHI device's IPCR channel is removed, or
> when /dev/qrtr-tun is closed after it has carried traffic.
> 
> That state is used only by the AP/modem QMI handshake, at boot and

What state?  You're talking about the modem_sq, modem_ready,
etc. mentioned in the first paragraph?  If so you could make
it clearer by rearranging this a bit.

(I think your description overall is very good, however.)

I have one more comment below, but I think you can safely
simplify this patch description.

					-Alex

> after a modem restart. A BYE for another node during the handshake can
> stall it. If modem_ready is cleared after the INIT_DRIVER response,
> nothing sets it again until the modem's QMI service reappears, normally
> when the modem restarts, so ipa_qmi_ready() never calls
> ipa_modem_start() and the modem network device is not created. A
> zeroed modem_sq also makes a pending INIT_DRIVER request or
> INIT_COMPLETE indication fail with -EINVAL. A BYE that arrives after
> the handshake has no immediate effect: nothing reads this state again
> before the modem's next restart, which resets it anyway.
> 
> Ignore a BYE for any node other than the modem's. Until the modem's
> QMI service has been seen its node is not known, so keep resetting on
> any BYE in that case, as before. The only other in-tree bye callback,
> in the Qualcomm USB audio offload driver, already checks the node.
> 
> This was found by an AI code review agent while reviewing a QRTR
> selftest that closes /dev/qrtr-tun, and confirmed by reading the code.
> The Sashiko AI review of an earlier, withdrawn IPA patch had noted in
> passing that ipa_server_bye() ignores its node argument [1]. On a
> distribution 7.0 kernel, with no kernel change, closing /dev/qrtr-tun
> after it has carried one frame from a test node delivers a BYE for that
> node to an unrelated local QRTR server socket, which is the message
> IPA's QMI server gets; without the frame, no BYE arrives. The IPA reset
> itself has not been triggered, and the fix is build-tested only (arm64,
> W=1): I have no IPA hardware. The fix and this message were drafted
> with an LLM coding assistant and reviewed by me.
> 
> Fixes: 530f9216a953 ("soc: qcom: ipa: AP/modem communications")
> Link: https://lore.kernel.org/178915233401.219967.3094305844336909787@kernel.org [1]
> Signed-off-by: Murali Krishna <muralikrishna2444b@gmail.com>
> ---
>   drivers/net/ipa/ipa_qmi.c | 7 +++++++
>   1 file changed, 7 insertions(+)
> 
> diff --git a/drivers/net/ipa/ipa_qmi.c b/drivers/net/ipa/ipa_qmi.c
> index d771f3a71f94..17a14de4b802 100644
> --- a/drivers/net/ipa/ipa_qmi.c
> +++ b/drivers/net/ipa/ipa_qmi.c
> @@ -154,6 +154,13 @@ static void ipa_server_bye(struct qmi_handle *qmi, unsigned int node)
>   
>   	ipa_qmi = container_of(qmi, struct ipa_qmi, server_handle);
>   
> +	/* We get a BYE when any node goes away.  Once the modem's node
> +	 * is known, ignore those for other nodes.
> +	 */
> +	if (ipa_qmi->modem_sq.sq_family == AF_QIPCRTR &&

Is it actually necessary to verify that the family
field is AF_QIPCRTR?  The existing code assumes it.

Will any messages actually arrive that are *not* that
family?  If so, this function should ignore all such
messages (first, separate from your new check for
matching node).

Please, either:
- Drop the first part of this if statement if possible
     or
- Add a new patch that returns early if the sq_family
   is not AF_QIPCRTR, then add "this" patch to return
   early if it is not the modem's sq_node.


> +	    node != ipa_qmi->modem_sq.sq_node)
> +		return;
> +
>   	/* The modem client and server go away at the same time */
>   	memset(&ipa_qmi->modem_sq, 0, sizeof(ipa_qmi->modem_sq));
>   
> 
> base-commit: c1c39137dcc3134010566ff29a81c93124efa539

