Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797856766;
	b=Ws8NsVOCCTJi+6BZoxNtbg3XNxuJWO2cqi7084mtdzZ+IVsSzohAETeFRIGYfSL1lI0X
	 W/W+VhjYyrcikNcOJBvUUoBdtCWKD8lK7FejeV1i/0o2n6x37IqTgEA4zplsTWgdeXRJK
	 WJi3+atkBrl/BgfpXop7VNBUWbqr37nj57z5ynEHzODWvISKXZvirm5qlkSayC70k+GRC
	 eZKCt2zR6+1qcQYZSd69ZWSKaiwlwEklZe9hPRL7N46GP5h8RhBVBpSOxY26CwxEzNZez
	 6lP2H2aiSE7m8YsWnRqop8PrOKHlBDQ+TcRlN6NrspFLY4bvdioPL5DJ6dMkAPbZ5pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797856766;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=dt8Zk3umj+8icHXIFwYU0wSak8/JY66Ouz9uew94vAk=;
	b=VIlOrMT0Mzq02UgjelbCyRSRUfJttr9BN+lMnt+bcGf3I2N0hiGQuy6VlHrfiM3ISUfk
	 352fFKSCAE0PVFaGAAk4bRBYtHwyZrB6FhBgbvVf2zxcmvegzdkKL6DkuuDafmjYhyr4G
	 sm3KrJMRuRALV5T0LIu9DIB1ASFmYzyKonJiH33GQ5ZN7KcmCbkkRfrw2EwZubg6Fp6Ip
	 r9eQEmvN7FPifoFMzISj3tNWFQaqic+2sH0QpeABpueGR8RcHa1zhYxqGBT6mZjNLCwMl
	 rgZTQKZni2JVuWSnMHIZyFptln38GspPeQiSb/bL2ML/mgLNpwrIHM15G15i0YmOzOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cJKCwOo5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 729BB606A68D
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 12:39:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cJKCwOo5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE66B1F00AE8;
	Mon, 21 Dec 2026 12:39:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797856766;
	bh=dt8Zk3umj+8icHXIFwYU0wSak8/JY66Ouz9uew94vAk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=cJKCwOo5guXRYMQp8MnPqmP7Zar8Jeu7niGqtQuptsFDra5cYiHzOgIT0S0oFW+1a
	 aBSP6mZ9cGc8wgbAkEF0GfRySr3k22Kdmb6qcNTQOGKv+rJVjBMbFfxVA+3dLG5qqg
	 z36eowOu5JK3gPA0lq2C+aaVQ7qJVuq0Dj+rG51C4E4KBsty27yuZlfAaC7nVkzLGO
	 oS127imKiXLRJ/qRExfsuS9S/DhwsilXJKG25Y2iren6RNH2u/y69FnFx62td4/K0H
	 +xHzIq1dfOB20vw/ibZRU4tyeACFKSU6WiW7IFoHyQdUpTZuvi2mBJlZVkJXUcMYx9
	 4t9gK6RXIRa8g==
Subject: Re: [PATCH] net: mvpp2: fix fwnode leak in ACPI fixed-link check
From: netdev-bot+sashiko@kernel.org
To: zhiqizhangg@gmail.com
Cc: netdev@vger.kernel.org, marcin.s.wojtas@gmail.com, linux@armlinux.org.uk,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com
Date: Mon, 21 Dec 2026 12:39:25 +0000
Message-ID: <179785676528.3147.11668483529363380562@kernel.org>
In-Reply-To: <20261217120926.2743-1-zhiqizhangg@gmail.com>
References: <20261217120926.2743-1-zhiqizhangg@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit message says the leak it fixes does not exist.

--

net: mvpp2: fix fwnode leak in ACPI fixed-link check

This patch changes mvpp2_use_acpi_compat_mode() to store the result of
fwnode_get_named_child_node(port_fwnode, "fixed-link") and then call
fwnode_handle_put() on it. It keeps only a boolean for the compatibility
check. The commit message says this fixes a leaked fwnode reference on
every probe of an ACPI port that has a fixed-link child node.

> An ACPI port with that node therefore leaks one fwnode reference every
> time it is probed.
>
> [ ... ]
>
> Fixes: dfce1bab8fdc ("net: mvpp2: enable using phylink with ACPI")

[Severity: Medium]
Does the old code really leak an fwnode reference on this path?

mvpp2_use_acpi_compat_mode() returns early for anything that is not an
ACPI node:

    if (!is_acpi_node(port_fwnode))
        return false;

That means fwnode_get_named_child_node() only runs on ACPI device or data
nodes. It dispatches through the primary node's ops to
acpi_fwnode_get_named_child_node(). That function returns the matching
child without taking a reference:

drivers/acpi/property.c:acpi_fwnode_get_named_child_node() {
    ...
	fwnode_for_each_child_node(fwnode, child) {
		if (is_acpi_data_node(child)) {
			if (acpi_data_node_match(child, childname))
				return child;
			continue;
		}
    ...
}

The returned child is also an ACPI device or data node. Both
acpi_device_fwnode_ops and acpi_data_fwnode_ops come from
DECLARE_ACPI_FWNODE_OPS, and that macro sets no .get or .put callback.

fwnode_handle_put() goes through fwnode_call_void_op(fwnode, put), which
does nothing when the ops table has no .put. So the added put is a no-op
for every node that can reach it. Refcount behavior is the same before
and after the patch.

The change looks fine as a consistency cleanup that follows the
fwnode_get_named_child_node() contract, the same way phylink_parse_mode()
does. Should the commit message describe it that way, without the leak
claim and the Fixes: tag? With the tag, stable maintainers may backport
it as a fix for a leak that does not occur.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217120926.2743-1-zhiqizhangg%40gmail.com
