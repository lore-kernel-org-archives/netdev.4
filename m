Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156944;
	b=DjhKYvKF/ZtipGwMhaSjEAFmqRm01yY+QiKUgfEBrU+51ZA83cdk1FCkXd2FR12bKItM
	 w/C6JbS4JW2aR9mdXm3OrHiCRW+TF97UFLLRtcIaA1ABs9neho/q0x1DWtBnNMRdJqE+0
	 O4B0JTFqwy0VtgKuDdVB79jofBk64/+BXNBdFJlleHNi6jpDqavRFzAVCwBvvl0ZFdLQR
	 +yCgXRDcKCzu6LpywSmuy+srLWgdGSAOq+i7s0Greas/m1y/b2UrMPxXFrfQjjPvNsvRJ
	 kWgRUTUh0KIiblgYC0XlCPH1+wtOyt6Da5GSaKq4r17dfMUapSlxiHJqE6UjkFubWJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156944;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=2J4DKQuXprbVxtYCG2GSZwjcp5ILccx16nsFTYHtYoc=;
	b=aZBIvFDnweZAmL5PaFCCYBXurxyXw95++esiZ8kB4VNaSl30vBnUa8cOJPJFbbVfWi6j
	 oE8pharS7AHe40nFoeT2bmDr5pQuxcDe27n5RfEzZgz9BOzvu0unGGJbFmNvaw1OhwrMK
	 zgqN2iurqOFl8FpKmfM/L8X9KojSj2KoDNdgFJHqYbLCQRR7LubWfUBSWwz0MGNvYIz0N
	 haUvWvqnwMwMr/PvienpQwP69blni3lsnXXPM5ygqe1jtNO613K0Uhpm+zMKqmyW0PduA
	 IER7xsYfnGvxjRWi4SGF5kdmo+GFb2sYt2wYcX0r2uE1IXCtQdVqoKxA6gCshit3BoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=erpWgaxc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34A8B606A688
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 10:15:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=erpWgaxc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 716721F00936;
	Sun, 13 Dec 2026 10:15:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797156943;
	bh=2J4DKQuXprbVxtYCG2GSZwjcp5ILccx16nsFTYHtYoc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=erpWgaxcwyUgG34oJEycQo0Rjrwgm6F4Wz8A+sE0PF2luVjRk0CBGcBXlsks9/qPG
	 8f8WSKGcE1SF7tiAzoPSd4HKd2B2qzy+vo98wSVXkqIv6wyGFy6mqIgntN7h0JTThl
	 NAWO38MSVEMjopCQi2uj7H8G3PW9VMhoRF3Ck0IL6s6LMzfr6vOnRaGzaLH8rEoo4s
	 fpfUZv/7bJpWsYJqFp9+2RxQJuoQFIkeGcuB/01Yef+v+MDPf/lH2lT4pVAbCljxAn
	 BkqAZLl0Y+/ucMyWng2/gj7/j1ApAEB2tC7S2yyUlmlRlC7XFoBxx9fAlgJj1eyNKb
	 rh3E3L08mCurA==
Subject:
 Re: [PATCH net v2 2/2] net: ipa: ignore BYE for nodes other than the modem's
From: netdev-bot+sashiko@kernel.org
To: muralikrishna2444b@gmail.com
Cc: elder@kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org
Date: Sun, 13 Dec 2026 10:15:43 +0000
Message-ID: <179715694303.3136.17997443625995716218@kernel.org>
In-Reply-To: <20261209095540.13069-3-muralikrishna2444b@gmail.com>
References: <20261209095540.13069-3-muralikrishna2444b@gmail.com>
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

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] In ipa_server_bye() (drivers/net/ipa/ipa_qmi.c), a BYE from
  the modem is now handled only after the client handle has filled in…
- [Low] This commit adds a plain load of ipa_qmi->modem_sq.sq_node in
  ipa_server_bye() (drivers/net/ipa/ipa_qmi.c:168).

--

net: ipa: ignore BYE for nodes other than the modem's

This commit makes ipa_server_bye() ignore a QRTR BYE whose node id does
not match modem_sq.sq_node. Before this, a BYE for any QRTR node cleared
modem_sq and the modem_ready, indication_requested and indication_sent
handshake flags.

> diff --git a/drivers/net/ipa/ipa_qmi.c b/drivers/net/ipa/ipa_qmi.c
> index f71e1e29c130c..ff04d2e4c2da5 100644
> --- a/drivers/net/ipa/ipa_qmi.c
> +++ b/drivers/net/ipa/ipa_qmi.c
> @@ -164,6 +164,10 @@ static void ipa_server_bye(struct qmi_handle *qmi, unsigned int node)
>  	if (!smp_load_acquire(&ipa_qmi->modem_sq.sq_family))
>  		return;
>  
> +	/* We get a BYE when any QRTR node goes away, not just the modem */
> +	if (node != ipa_qmi->modem_sq.sq_node)
> +		return;
> +

[Severity: Medium]
With this check and the sq_family gate from the earlier patch in the
series ("net: ipa: ignore BYE before the modem's QMI service is known"),
ipa_server_bye() only acts on a BYE after ipa_client_new_server() has
filled in modem_sq. The server-side flags, though, are set from the
server handle, and nothing records which node sent the request:

drivers/net/ipa/ipa_qmi.c:ipa_server_indication_register() {
    ...
	if (!ret) {
		ipa_qmi->indication_requested = true;
		ipa_qmi_ready(ipa_qmi);		/* We might be ready now */
    ...
}

The earlier patch says INDICATION_REGISTER can arrive before NEW_SERVER
is seen. What happens to indication_requested if the modem goes away in
that window? For example:

  modem sends INDICATION_REGISTER
    ipa_server_indication_register()
      indication_requested = true
  modem crashes before the client handle handles NEW_SERVER
  name server ctrl_cmd_bye() sends a BYE with the modem's node
    ipa_server_bye()
      sq_family is still 0, so it returns early

indication_requested stays true. ipa_modem_crashed() does not reset the
QMI state, so the flag carries into the next modem boot.

On that boot, ipa_client_init_driver_work() sets modem_ready and calls
ipa_qmi_ready(). If uc_ready is set, ipa_qmi_indication() acts on the
stale flag:

drivers/net/ipa/ipa_qmi.c:ipa_qmi_indication() {
	if (!ipa_qmi->indication_requested)
		return;

	if (ipa_qmi->indication_sent)
		return;

	ipa_server_init_complete(ipa_qmi);
}

That sends INIT_COMPLETE and sets indication_sent before the new modem
instance has registered for it. When the new instance later sends
INDICATION_REGISTER, the indication_sent check returns early and
INIT_COMPLETE is not sent again.

Can this stall the handshake in the same way the series is trying to
prevent? Before the series, the unconditional BYE handling cleared
indication_requested in this case.

The server request handlers get the requester's sq. Would it be better
to record the modem client's node there, so a BYE can be matched to the
node that set the server-side flags, instead of relying on modem_sq?

[Severity: Low]
Is this plain read of modem_sq.sq_node racy against
ipa_client_new_server()?

ipa_server_bye() runs on the server handle's ordered workqueue.
ipa_client_new_server() runs on the client handle's own workqueue, since
each qmi_handle_init() allocates one. It writes the field with plain
stores:

drivers/net/ipa/ipa_qmi.c:ipa_client_new_server() {
    ...
	ipa_qmi->modem_sq.sq_node = svc->node;
	ipa_qmi->modem_sq.sq_port = svc->port;
	/* Set last: ipa_server_bye() reads the node once this is set */
	smp_store_release(&ipa_qmi->modem_sq.sq_family, AF_QIPCRTR);
    ...
}

The release/acquire pair on sq_family only orders the first
publication. If sq_family is already AF_QIPCRTR, the acquire in
ipa_server_bye() succeeds right away and is not ordered against a new
store to sq_node. That can happen in two ways:

- The modem service is re-registered without a BYE. ipa_client_ops has
  no del_server, so modem_sq stays published.
- A new NEW_SERVER is handled before an older BYE.

A BYE for an unrelated node, such as /dev/qrtr-tun closing as described
in the commit message, can then read sq_node while it is being
rewritten. KCSAN would report this.

Should sq_node be accessed with READ_ONCE()/WRITE_ONCE(), or should the
two handlers share a lock?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209095540.13069-1-muralikrishna2444b%40gmail.com
