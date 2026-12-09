Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830856;
	b=TR2f4QIkkiJi43YEZ5YYAMj1JMgh1Q2yuNULYDbHPpDGgqLlb77eMDbAmEF8RFzVSEGb
	 DBxj3OmRf1F9qZtO6oq7Wq6dM7Rqq5nMnqleJevsJDzU4vTRlxVpaddJTTR7ah5y22VVr
	 9z2mRYg9sKxjSAFm+Cz6WhTTwRGccuuBBcgZ2qEsVNjswi5FWVNmObrNgEgAkaVA+zf1C
	 Vx/Jt1sF0I1iX6VO+UrrKJFVVP68hLiQO9c4VMi/T2QIKrAzib9B7dFeS3s2jRbZ3+lhI
	 Fmqs6gXhBsHjoxHPHkCpZ6fkRC8b0UvpD/QFHFCaV/Aum0w73VpEqGBJaRC2wJpv8eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830856;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=7oYCNWFuvz00sPQr8quH2pMG7OEtVhiAIB0P4/A6N4E=;
	b=OM85E/1Vp+ZPZWvNek1nX9ozwFxquPrA5nSSvZWwokee1UIpFqhrjvRin5zo3u2O6Yjn
	 5ZZICSQOQZcmGaatGjBZxOeNDIth/f3zI4y5JMsWMBWWYxxH53Uss3+pGKfwArVxrCWwy
	 xzu92XW5joX/0UC5+OXgtqijhq7s4J5fx1MgtW7LGnReVJyZrXlQN8wsjwV/Z+v7UOcLv
	 zlE4TCACFztwqubQpDo59lnQGoQZ3EkrJKLGDYTo0F6piHatNPAu5Tol3NBwSw3j+ptGY
	 D9/MPrSUc7z55HK84pQxTCK0Bv3I321LOAJxplL6CQoqkZ0NIKJL+eNO9xh3amZJcEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O7fxS2gN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E488606A32D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 15:40:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O7fxS2gN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACD201F00936;
	Wed,  9 Dec 2026 15:40:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796830856;
	bh=7oYCNWFuvz00sPQr8quH2pMG7OEtVhiAIB0P4/A6N4E=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=O7fxS2gN9C3kWUxvJwixR4meqU3RD69fSXMc0+qLkM8nf4bqV74OcjwrBw9Alt3hs
	 HldSIMCXju79YsAe/c1Jn/GASXIvv4l0FS+MIUNNtY8hCCKomnirH7/FG8+7xooKrY
	 lNOBpCYxycWo1gDqBTRhFfNhgMIAAQMb7rf8DG4WjhuCaSX2G2R59HVYJ3IGdP4jXO
	 /WqgDCRdomCwi/FEQoWtAySJaWnYqNXHyISdQJWKP4/QL5PcHEAITEPsERD/FdLqY2
	 Zqpy6V58cHdjofbRnOTgBzx3FbPzTVkbkvgJdD2bJ8id89xEW9LWx5ZhfrfwFokWqo
	 s6sP+D9PvHumg==
Subject: Re: [PATCH net] net: ipa: ignore BYE for nodes other than the modem's
From: netdev-bot+sashiko@kernel.org
To: muralikrishna2444b@gmail.com
Cc: elder@kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org
Date: Wed, 09 Dec 2026 15:40:55 +0000
Message-ID: <179683085522.3148.4172416663505467062@kernel.org>
In-Reply-To: <20261207034316.310232-1-muralikrishna2444b@gmail.com>
References: <20261207034316.310232-1-muralikrishna2444b@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The fix leaves a window open, and the commit message gives an
  inaccurate reason for it.
- [Medium] The new check in ipa_server_bye() is a check-then-act on
  modem_sq with no lock, and the field it checks is written from another…
- [Low] The header comment on ipa_server_bye()
  (drivers/net/ipa/ipa_qmi.c, line 150) still reads '/* All QMI clients…

--

net: ipa: ignore BYE for nodes other than the modem's

This patch makes ipa_server_bye() return early for a BYE from a node
other than the modem's, once the modem's node is recorded in modem_sq.
Until the modem's QMI service has been seen, every BYE still resets
modem_sq and the handshake flags, as before.

Link: https://lore.kernel.org/178915233401.219967.3094305844336909787@kernel.org [1]

> diff --git a/drivers/net/ipa/ipa_qmi.c b/drivers/net/ipa/ipa_qmi.c
> index d771f3a71f94f..17a14de4b8022 100644
> --- a/drivers/net/ipa/ipa_qmi.c
> +++ b/drivers/net/ipa/ipa_qmi.c
> @@ -154,6 +154,13 @@ static void ipa_server_bye(struct qmi_handle *qmi, unsigned int node)
>  
>  	ipa_qmi = container_of(qmi, struct ipa_qmi, server_handle);
>  
> +	/* We get a BYE when any node goes away.  Once the modem's node
> +	 * is known, ignore those for other nodes.
> +	 */

[Severity: Low]
This isn't a bug, but the comment above ipa_server_bye() still says:

/* All QMI clients from the modem node are gone (modem shut down or crashed). */

That disagrees with the new comment here. In net/qrtr/ns.c,
ctrl_cmd_bye() sends a BYE to every local server whenever any node
goes away.

Should the header comment be updated to match?

> +	if (ipa_qmi->modem_sq.sq_family == AF_QIPCRTR &&
> +	    node != ipa_qmi->modem_sq.sq_node)
> +		return;

[Severity: Medium]
Can a BYE for another node still stall the handshake before this
check takes effect?

Only ipa_client_new_server() sets modem_sq.sq_family. It runs on
client_handle when the modem's IPA service appears. The modem's
INDICATION_REGISTER request arrives separately, on server_handle:

ipa_server_indication_register()
    ...
    if (!ret) {
        ipa_qmi->indication_requested = true;
        ipa_qmi_ready(ipa_qmi);

Nothing orders these two events. They come in on different sockets,
and each qmi_handle_init() allocates its own ordered workqueue.

Suppose the modem sends INDICATION_REGISTER first. A BYE for an
unrelated node then arrives before NEW_SERVER is handled, for example
from another remoteproc stopping, an MHI IPCR channel being removed, or
/dev/qrtr-tun being closed. sq_family is still 0, so this check does
not fire and indication_requested is cleared.

On initial boot, ipa_qmi_ready() needs indication_sent, which is only
set while indication_requested is true. Would ipa_modem_start() then
never be called, leaving the modem netdev missing?

The commit message says:

    Until the modem's QMI service has been seen its node is not known,
    so keep resetting on any BYE in that case, as before.

However, ipa_server_indication_register() receives the modem client's
sockaddr in sq, so the modem's node is known at that point. Could the
server request handlers record that node, so the check here also covers
this window?

The commit message also doesn't mention that indication_requested is
cleared in this case.

It isn't established whether real modem firmware sends
INDICATION_REGISTER before the AP has handled NEW_SERVER, so this may
be hard to hit in practice.

[Severity: Medium]
Can this check race with ipa_client_new_server()?

ipa_server_bye() runs on server_handle's ordered workqueue and
ipa_client_new_server() runs on client_handle's, so the two can run at
the same time on different CPUs. Neither one takes a lock around
modem_sq or the handshake flags.

Take the case where a BYE for an unrelated node is handled while
modem_sq is still zero, either at first boot or just after a modem
restart has reset it:

CPU1 (server_handle wq)
ipa_server_bye()
    sees modem_sq.sq_family == 0 and falls through

CPU2 (client_handle wq)
ipa_client_new_server()
    ipa_qmi->modem_sq.sq_family = AF_QIPCRTR;
    ipa_qmi->modem_sq.sq_node = svc->node;
    ipa_qmi->modem_sq.sq_port = svc->port;
    schedule_work(&ipa_qmi->init_driver_work);

CPU1
ipa_server_bye()
    memset(&ipa_qmi->modem_sq, 0, sizeof(ipa_qmi->modem_sq));
    clears modem_ready, indication_requested, indication_sent

system_wq
ipa_client_init_driver_work()
    qmi_send_request(qmi, &ipa_qmi->modem_sq, &txn, ...);

qrtr_sendmsg() returns -EINVAL for a zeroed sockaddr. The same happens
for a torn one, if the plain stores and the memset interleave. Nothing
sends INIT_DRIVER again until the modem's service reappears. Isn't
that the same stall the commit message says this patch fixes?

The window is only a few instructions wide. The memset racing with
new_server was also possible before this patch.

Would a lock that serializes modem_sq and the handshake state across
ipa_server_bye(), ipa_client_new_server(),
ipa_client_init_driver_work() and the server request handlers close
this race?

>  	/* The modem client and server go away at the same time */
>  	memset(&ipa_qmi->modem_sq, 0, sizeof(ipa_qmi->modem_sq));
>

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207034316.310232-1-muralikrishna2444b%40gmail.com
