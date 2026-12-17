Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527821;
	b=rx0HpsGR+5xYdaU0Imgg7e2AmN5Kohe+ADhPtNb8l3TsGWnDNxllbgfjXkQxCmmJHyHI
	 nKfAQvLxccI/reFEGKG0bf60QJ8+ID8VJWYYUxV4jRZ6Vyt+QZy3VBMFJFnrQB5Resqgs
	 UnFiUhPlczL31TJkxWEbOYWjSKy9a++/UU88IM7Sr5eM8faV7c7L9/1a9vgGQlyD8DLVD
	 o4TreVV6EDA9qLF3+QlndMLHCKrAdONfkYDyvP9q6gk8SBMjusqFFEk9Ny/nVfpmU5R1W
	 L8QO9AAPOIBUXm6wmwfLK6oai3j22215+WosbC9iPWf8OZrqhju+WDLB3quLfPiDOCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527821;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=dtMoSPYMQRP+ix3zMbTwpOyYvXbQX0AQ4yKim/AYrLg=;
	b=3hU2ysXqjjPi4+iION8/ZMkUNe4oakc2J43MyIfh6egSZBSLw9hyuoiIX9FrEKO47dg/
	 NtCH6Ppb04B5zmz1qRQj02phOIt07qrReRiiaaWfx5Wjo3V9OjqlguTVWza3wIae7Zbas
	 84aUrjvORbqkSdGil5+WmRYDNvi67D4QV8xLJWGSTPLV2dekrFOlI0i44+YJHcv7gC08F
	 CRt2cVuFK/ZaMQ5LhnY1pMI1qoSufjqzk9av5EQkbE4XDMbdTJJL3qIfGlVw1SPGg22qm
	 tinM2BDxscGOFCd4TUbsGiiyQEiD6BoEnEdsRJ1FaUA4fnT3sV9KCkV/58QvEFR6ckA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=fn273nH1;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FBD4606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 17:17:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FBD4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=fn273nH1
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so8353755e9.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 09:16:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797527818; x=1798132618; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dtMoSPYMQRP+ix3zMbTwpOyYvXbQX0AQ4yKim/AYrLg=;
        b=fn273nH15volPDLGuipYZwv7Nd5V5U5JfBEfJ6pYvy16Ux5L7R9VSfniWbmeI0txPH
         NgjeZbja/9cr4z65o4g5aualEfiZTLOTusyCmlDeQiLIY5RSigvtNKQdEj9r+0HfZ5tT
         cPnu3NNo1QSCBuDGPs7eYNRTKfCnirP0BOeXge8WbGO/vSq8pIPzge1dFRi3LmzcDhK/
         gTDMXxWkyhN2RvHlk47QtxpLMDTDmyImcysTAcEDWqQrhV9m+c2GbUxh3R4ysqdb5dhQ
         l/YCGtUd//y9E+2C7bA7eP4K3XGKZCtH1pA+OBd1VjCVcGEgKbG/J4WbinbJ9nV9NTL7
         ij8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527818; x=1798132618;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dtMoSPYMQRP+ix3zMbTwpOyYvXbQX0AQ4yKim/AYrLg=;
        b=S+cAlM3zlgDvF5qFXh1inQX2aqwlrknJYkXT7LW6IU0CabQS4LaQQEedOcuZlr5C53
         38NUMtTFRt5GNHKaXtOMKtGe+r68C3anJA1rYNkK/rfgra7JawibNjcAJmmlLtALV0j7
         E/CAXOIV3NAHujxVCmzoCnw7/5AVlVjmovSdgsrV+Nt0LrBZbGXjSf44D0Er3T2I2MpV
         HmkGsf6RhAIqV7z9pVVFg3Dec6khxvw1qNbcZB/1cNjqRbPFYXwlRdy++P520Tg0yIcn
         YF6FWsFNECcW1FmS3KCqOwOacg3q0AVrIUyh9iE2Uf5okfxjsA4zJSrAr0QOg/QlT/Ga
         c5hA==
X-Forwarded-Encrypted: i=1; AL+hErFldbx6tYW7ZDhL5OWpMXcgjDOfsQ2SPNzSEV8fwir0zdn0RBfipGB91nmD7BL6EqeFrTTO7Jg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFMDLZ1UxZny7jw4kVHkLIZVqUj5VyMfX1sby1klAAgRuMQ35FB
	BDt99lnH8orpHa1azyJwXvZPKvK4StPVPzDyC63ifCyjlKD0Xe/zQAhl7a+YjWy/xQo=
X-Gm-Gg: AZFdTZdw+lqPpB+HPXruaiXQI5ViJnzNY6CCnoIJuOFatHcGw+eeWSHyWvcqYGg9ZzX
	vtb8n449wZIGOTyqFkidoW+ENqzN6p9HEVj4RhO2T7mV1bMgA4wOC8FKn03+TVSCUEZTs7HpLcV
	LRCdo1h8BwJMXfFTvdeXH96emUjnhe/UqY0poE28ieLjwiEfY/divQMPAn7G3yjbWLZzC5EByGB
	U4z+A07AQU7LbFXOyQPhRN+cQJ7Waxbi8OO23qRfmtFrPvC0UuvFk8S+OmE53f19SXBtwWlthmG
	st9gQSuYYVxVSEn/4ESEHaWdL1SORCQAD76MTHyfaYL2HTf4Y08T9KfGuoX1+bVO8glrDmQQbff
	bG/TMUgvR9+EI/QSppw36vqSwpjE5wJRoKURjhuUm8R4+JyoA0lvi694WO6z7dm77t/RaXgqFAw
	eHbng21FOcP8pCToznxHCMbDAkCTQR/HFR1stl4JT3S+gdcp0oWqQCR36mqEN7wth8dHpk93Dsl
	DDzNdYOfMMATlHPp6vC5ycxKz48XtkF8RDgv9LXM893JxgLmW+quKynC+iHN3bINE6bKLh7Tp0P
	uk5fU0d76hFzuAuVMWApF9LrUJL9GygQ41z1osNBnVo8uqPgJAk39an6oIJcCQ==
X-Received: by 2002:a05:600c:3146:b0:4bd:8ecf:55b1 with SMTP id 5b1f17b1804b1-4bd9e0c02f9mr52013835e9.24.1797527818515;
        Thu, 17 Dec 2026 09:16:58 -0800 (PST)
Received: from linaro.org ([2a02:2454:ff25:4f10:1482:71d3:5be7:26b4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd89790912sm258572115e9.7.2026.12.17.09.16.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:16:58 -0800 (PST)
Date: Thu, 17 Dec 2026 18:16:56 +0100
From: Stephan Gerhold <stephan.gerhold@linaro.org>
To: Andrey Derkach <gabin278@gmail.com>
Cc: Manivannan Sadhasivam <mani@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Kalle Valo <kvalo@kernel.org>,
	Marcel Holtmann <marcel@holtmann.org>,
	Murali Krishna <muralikrishna2444b@gmail.com>,
	netdev@vger.kernel.org, linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH net v4] net: qrtr: smd: hold packets that arrive before
 probe has finished
Message-ID: <ayQZCLqM0LlHuwE3@linaro.org>
References: <20261210112606.345505-1-gabin278@gmail.com>
 <ayOy1PRglNF94bO6@linaro.org>
 <20261217123138.1270980-1-gabin278@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217123138.1270980-1-gabin278@gmail.com>

On Thu, Dec 17, 2026 at 02:31:38PM +0200, Andrey Derkach wrote:
> On Thu, 17 Dec 2026 11:00:52 +0100, Stephan Gerhold <stephan.gerhold@linaro.org> wrote:
> > Can you try this patch instead and see if that also fixes the issue?
> 
> Yes, it fixes it too. I tested it on a Redmi Note 5 Pro (SDM636, modem
> over GLINK): 7.3 with your two rpmsg core patches, and your qrtr patch
> on top of smd.c from before v4. The modem came up fine in all 21 boots,
> also with a 50 ms delay added in probe, with an RT task slowing probe
> down, and with the ADSP running. The old smd.c with the same delay
> crashes. Modem crash, restart and reloading qrtr_smd work too.
> 
> That kernel also has my GLINK patch [1]. Without it, 1 of 5 boots with
> the RT task still lost the modem's HELLO, so that patch is still needed.
> 

Thank you for your tests and for confirming that the GLINK patch is
needed as well! I will try your GLINk patch when I get the chance.

> > I'm not 100% sure about the lock ordering there.
> 
> Lockdep reports a possible circular dependency on every boot:
> 
>   &node->ep_lock --> send_lock --> qrtr_node_lock
> 
> Probe holds send_lock while qrtr_endpoint_register() takes
> qrtr_node_lock, ->xmit takes send_lock under ep_lock, and broadcasts
> take ep_lock under qrtr_node_lock. I don't think this can hang in the
> normal case, because the new node is not on the list yet while probe
> waits for qrtr_node_lock. But lockdep turns itself off after the report.
> 
> The error path can really hang. If rpmsg_dev_open_ept() fails, probe
> calls qrtr_endpoint_unregister() with send_lock held, and that takes
> ep_lock. When the open fails on GLINK's 5 s timeout, the HELLO work is
> already in ->xmit, holding ep_lock and waiting for send_lock. I forced
> the open to fail in a test build: both got stuck, and the modem stayed
> down until reboot.
> 

Thanks, it looks like we need to change the locking a bit. Using a
completion instead of a lock for the initialization race could fix both
problems I think (untested):

diff --git a/net/qrtr/smd.c b/net/qrtr/smd.c
index 14d47247e1a3..7d4bb0d4eba7 100644
--- a/net/qrtr/smd.c
+++ b/net/qrtr/smd.c
@@ -4,6 +4,7 @@
  * Copyright (c) 2013, The Linux Foundation. All rights reserved.
  */
 
+#include <linux/completion.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
 #include <linux/skbuff.h>
@@ -16,7 +17,9 @@ struct qrtr_smd_dev {
 	struct rpmsg_endpoint *channel;
 	struct device *dev;
 
-	/* Protect against channel open/close while sending */
+	struct completion open_done;
+
+	/* Serialize sends against channel removal */
 	struct mutex send_lock;
 };
 
@@ -47,6 +50,8 @@ static int qcom_smd_qrtr_send(struct qrtr_endpoint *ep, struct sk_buff *skb)
 	if (rc)
 		goto out;
 
+	wait_for_completion(&qdev->open_done);
+
 	scoped_guard(mutex, &qdev->send_lock) {
 		if (qdev->channel)
 			rc = rpmsg_send(qdev->channel, skb->data, skb->len);
@@ -78,14 +83,14 @@ static int qcom_smd_qrtr_probe(struct rpmsg_device *rpdev)
 	if (rc)
 		return rc;
 
-	/* Block sending until we have fully opened the channel */
-	guard(mutex)(&qdev->send_lock);
+	init_completion(&qdev->open_done);
 
 	rc = qrtr_endpoint_register(&qdev->ep, QRTR_EP_NID_AUTO);
 	if (rc)
 		return rc;
 
 	qdev->channel = rpmsg_dev_open_ept(rpdev, qcom_smd_qrtr_callback, qdev);
+	complete_all(&qdev->open_done);
 	if (!qdev->channel) {
 		qrtr_endpoint_unregister(&qdev->ep);
 		return -EREMOTEIO;

> Two smaller things:
> - If probe fails before the channel is opened, nothing is sent back to
>   the modem. Before, the endpoint destroy sent a CLOSE and the modem
>   opened the channel again. Now it waits and crashes after 40 s.

I think this should only happen on allocation failures, right? I would
expect the same problem would occur if rpmsg_create_ept() fails before
opening the channel.

> - rpmsg_ns has no .callback and sets rpdev->ept itself. After your
>   second patch nothing frees that endpoint on remove (virtio only).

Good catch, I think rpmsg_ns should also destroy the endpoint itself if
it creates it manually.

Thanks,
Stephan
