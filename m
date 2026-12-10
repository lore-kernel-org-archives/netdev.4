Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796862222;
	b=AtySwb668BJfWKDAMMo9SxDutmo/4ygJ6EoT9/qGWbSFUUviR0ABHIXLYEkWup6rAgu6
	 CqGs/4bqf7RcyTBVzUfL+t0uJ0FhzHgEv2/aKbbAcGJotvSE3F28LFPNrDeGKxDpKy6CR
	 1gT8DKulc4LthwQgT25DBytKFNPqpPn57NvmhimWLpPZCZoyibNR1RCahsABRD6TmFSUV
	 jtq6yw2ajiK2b6+Rm1gfpeLn+AlE24dP87NFwqO34if3hBpk6uB5nlQFM9pNqpd5e5mK4
	 h2kVX/i1k0fHlYz0uOaJU14tk4cmEppMHrl0xBsvUEvVfYiz9yR+k9hDTGDCOQ9Ociw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796862222;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=lPYRS5a2Yn2m4hmDuJPUpV84v/vKatHMv8u1KIm9X6I=;
	b=f4l8UEUL46gCBbK1wMtsNLrpJCm8oeitibcxaURnn43YCUFj4cAv/XZyVd5+oM05QbU6
	 FGSzjNWLc7lB6J6yBSKA8Y599Z543o7Hryq5u0VzHCMsv6G47srt31aNjeu2lnvCEizK8
	 ga5bN+EAkAyX7BSoQw5hiVh4z129tuwfnnFHe6NnP1sVddnpIjFlwcdHK7oioBKlbXft4
	 sQKrbcGfAJO/6gsKpyAdwnKk7WVa9oT/x4Z0xVOO7U9FvI24J3dLnxycgH0yitrRhkWil
	 EvBiIEbChzFjkB3h+leDyLD7P9OKR56oQs+L6KhDh2PSrlTrJRI97/vEQyChCZY4d1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KmKw+FN2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98A32606A31A;
	Thu, 10 Dec 2026 00:23:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KmKw+FN2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8AEF91F00936;
	Thu, 10 Dec 2026 00:23:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796862222;
	bh=lPYRS5a2Yn2m4hmDuJPUpV84v/vKatHMv8u1KIm9X6I=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=KmKw+FN2YSbFNDkhZbNxTqszHleVNjpRgfq/c8h0m+VkR6rhYOtBIAhcgWXS4UjJD
	 1yal84eLA9kwMAUybMvbMugiMnCgwgqUCA18p0SF9jyoIJ7C216gVltvQli0n+VF0/
	 0XP+50OrTsR82/8sHDJY1P/Vmln5zIQslWUd1XXHlSJwI6NtO+TMttpROWoaOSYwBJ
	 0r1S288uuV9iaaca1m3PP3KWd/Fk2mYIUJ2z3EL2VJ9U8/KiggeMEW6S538r8Ufhw8
	 1Vu6QsZjjGfn9UfTMiLLykJzmy1QOKKv6fF+PEF0UNGp2ERgcFn3q/7QwHZwrfu5Xn
	 A+f3r1Ycs+Frg==
Subject: Re: [PATCH net v3] net: qrtr: smd: hold packets that arrive before
 probe has finished
From: netdev-bot+sashiko@kernel.org
To: gabin278@gmail.com
Cc: mani@kernel.org, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org, andersson@kernel.org,
 netdev@vger.kernel.org, linux-arm-msm@vger.kernel.org
Date: Thu, 10 Dec 2026 00:23:41 +0000
Message-ID: <179686222103.3148.17843392689302248869@kernel.org>
In-Reply-To: <20261206002248.1636316-1-gabin278@gmail.com>
References: <20261206002248.1636316-1-gabin278@gmail.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 (1) · Medium: 2 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] qcom_smd_qrtr_post_held() (net/qrtr/smd.c:155-161) is new.
- [Medium] The drain loop in qcom_smd_qrtr_post_held()
  (net/qrtr/smd.c:155) is `while ((skb = qcom_smd_qrtr_next_held(rpdev,…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but
  qcom_smd_qrtr_remove() (net/qrtr/smd.c:238-245) calls…

--

net: qrtr: smd: hold packets that arrive before probe has finished

This patch keeps packets that arrive before qcom_smd_qrtr_probe() has set
the driver data in a devres-managed skb queue. Probe drains that queue into
qrtr_endpoint_post() once the endpoint is registered, and sets the driver
data only when the queue is empty. The drain retries -ENOMEM with
msleep().

> diff --git a/net/qrtr/smd.c b/net/qrtr/smd.c
> index 8b30b8275a2d9..6645dc0dc462f 100644
> --- a/net/qrtr/smd.c
> +++ b/net/qrtr/smd.c

[ ... ]

> @@ -36,6 +67,122 @@ static int qcom_smd_qrtr_callback(struct rpmsg_device *rpdev,

[ ... ]

> +static struct sk_buff *qcom_smd_qrtr_next_held(struct rpmsg_device *rpdev,
> +					       struct qrtr_smd_dev *qdev)
> +{
> +	struct sk_buff_head *held;
> +	struct sk_buff *skb = NULL;
> +	unsigned long flags;
> +
> +	spin_lock_irqsave(&qrtr_smd_held_lock, flags);
> +
> +	held = devres_find(&rpdev->dev, qcom_smd_qrtr_held_release, NULL, NULL);
> +	if (held)
> +		skb = __skb_dequeue(held);
> +	if (!skb)
> +		dev_set_drvdata(&rpdev->dev, qdev);
> +
> +	spin_unlock_irqrestore(&qrtr_smd_held_lock, flags);
> +
> +	return skb;
> +}

[ ... ]

> +static void qcom_smd_qrtr_post_held(struct rpmsg_device *rpdev,
> +				    struct qrtr_smd_dev *qdev,
> +				    unsigned int *posted, unsigned int *dropped,
> +				    int *last_err)
> +{
> +	struct sk_buff *skb;
> +	int tries, rc;
> +
> +	while ((skb = qcom_smd_qrtr_next_held(rpdev, qdev))) {
> +		for (tries = 1; ; tries++) {
> +			rc = qrtr_endpoint_post(&qdev->ep, skb->data, skb->len);

[Severity: Medium]
Could this call trigger a lockdep "inconsistent lock state" report?

Before this patch, SMD and GLINK called qrtr_endpoint_post() only from
their hardirq handlers (qcom_smd_edge_intr(), qcom_glink_smem_intr(),
qcom_glink_rpm_intr()). Here it runs in probe, in process context with
interrupts enabled.

If a held packet is a QRTR_TYPE_RESUME_TX and a tx flow already exists for
its key, qrtr_tx_resume() takes the flow lock without disabling interrupts:

net/qrtr/af_qrtr.c:qrtr_tx_resume() {
    ...
	flow = xa_load(&node->qrtr_tx_flow, key);
	if (flow) {
		spin_lock(&flow->resume_tx.lock);
		flow->pending = 0;
		spin_unlock(&flow->resume_tx.lock);
    ...
}

Every flow waitqueue is initialized by the single init_waitqueue_head()
call in qrtr_tx_wait(), so all flows share one lockdep class. The rx
callbacks of other SMD/GLINK nodes take that class in hardirq context.
This path would now take it with hardirqs on.

The flow can already exist at this point:

- qrtr_endpoint_register() schedules qrtr_hello_work() right away.
- After the held HELLO and NEW_SERVER packets are posted,
  qrtr_node_assign() makes the node reachable.
- A local DATA send can then create a flow in qrtr_tx_wait() and set
  confirm_rx.

A RESUME_TX from the remote that arrives while this loop is still
draining, for example during the msleep() retries, would be held and then
posted from here.

I could not find a real deadlock on the same lock instance. The node's own
rx callback only holds packets while drvdata is NULL, so it never reaches
qrtr_tx_resume() during this window. Lockdep would still disable itself
after the report.

qrtr-tun already has the same class mismatch, because
qrtr_tun_write_iter() posts from process context. This patch makes it
reachable with SMD/GLINK alone.

> +			if (rc != -ENOMEM || tries == QRTR_SMD_POST_TRIES)
> +				break;
> +			msleep(QRTR_SMD_POST_RETRY_MS);
> +		}

[Severity: Medium]
Is there anything that bounds how long this while loop runs?

qcom_smd_qrtr_next_held() sets drvdata only when __skb_dequeue() returns
NULL. Until then, qcom_smd_qrtr_callback() sees NULL drvdata, and
qcom_smd_qrtr_hold() appends each new packet to the queue this loop is
draining. QRTR_SMD_MAX_HELD limits the length of the queue, but not the
number of iterations here.

qrtr_endpoint_register() schedules qrtr_hello_work() with no delay, so the
remote gets our HELLO near the start of the drain and can start normal
traffic. That makes this comment less reliable for the whole drain:

    Before it gets our HELLO the remote sends only a few packets

One iteration is usually short. With -ENOMEM retries, though, a single
packet can take up to 9 x msleep(10). A remote sending about 11 packets per
second would then be enough to keep the queue from ever being empty.

Probe holds the device lock the whole time, so unbind and rebind are
blocked as well. Before this patch, probe always returned right after it
registered the endpoint and set drvdata.

> +
> +		if (rc) {
> +			*last_err = rc;
> +			kfree_skb(skb);
> +			(*dropped)++;
> +		} else {
> +			consume_skb(skb);
> +			(*posted)++;
> +		}
> +	}
> +}
> +
> +/* from smd to qrtr */
> +static int qcom_smd_qrtr_callback(struct rpmsg_device *rpdev,
> +				  void *data, int len, void *priv, u32 addr)
> +{
> +	struct qrtr_smd_dev *qdev = dev_get_drvdata(&rpdev->dev);
> +
> +	if (!qdev)
> +		return qcom_smd_qrtr_hold(rpdev, data, len);
> +
> +	return qcom_smd_qrtr_post(qdev, data, len);
> +}

[Severity: High]
This isn't a bug introduced by this patch, but the new hold/publish scheme
serializes drvdata against this callback only on the probe side. Remove
still does this:

net/qrtr/smd.c:qcom_smd_qrtr_remove() {
	struct qrtr_smd_dev *qdev = dev_get_drvdata(&rpdev->dev);

	qrtr_endpoint_unregister(&qdev->ep);

	dev_set_drvdata(&rpdev->dev, NULL);
}

rpmsg_dev_remove() destroys the endpoint only after remove() returns:

drivers/rpmsg/rpmsg_core.c:rpmsg_dev_remove() {
    ...
	if (rpdrv->remove)
		rpdrv->remove(rpdev);

	if (rpdev->ept)
		rpmsg_destroy_ept(rpdev->ept);
}

So the rx callback stays live for the whole of remove(). Suppose a packet
arrives between qrtr_endpoint_unregister() and dev_set_drvdata(NULL). This
callback then reads non-NULL drvdata without a lock and goes straight to
qcom_smd_qrtr_post().

qrtr_endpoint_unregister() ends with:

	qrtr_node_release(node);
	ep->node = NULL;

Can qrtr_endpoint_post() then use a freed qrtr_node in hardirq context? It
might also pass a NULL node to qrtr_node_assign(), which inserts NULL into
qrtr_nodes and then dereferences node->nid.

The cover notes mention this ordering problem in qcom_smd_qrtr_remove()
and say a separate fix will follow.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261206002248.1636316-1-gabin278%40gmail.com
