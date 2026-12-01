Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796089857;
	b=jiAsMiCQNkyILJUicVy2SFSiVYpxFcAiDswnwJVcwZgGu+jzYY0KDG0AdwGbEQ+g7Mnw
	 M3IgW+Txes3mEm8Vg3+hTbE3Vc74xwkf1Paq8OAFLiDcHb0wwRsn+4Bxrz4V7AR/cUYmW
	 M0GMPgDa13PcAm9veRaxy0KjfbPrhGHqxpIk2hKsrYJYtext4apRn3m54GwiR85TZTNmM
	 Ir/EuKAlYHOogTg/MEcWfoExw15nOxDS019FJKjRVO+lgS4B/Le+zo41kCN+C8NbxTNqx
	 BH14Kd7lWfTKcZBCm+mAgvoG2v1QaIbgPLc0w8Rwe3TzQKUKTB+umZbu0Hna4WtFGOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796089857;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=y1r9v9ejm/K8Ow8P01Z6/m2/nb7jDdBm79mi61sUH4A=;
	b=Zi5JBkvCNf7o5SpO1tBzBgesZVOIQHJvCzrySqcO1aX2QEbi2iWR4Eo54uGWtpPftZ88
	 94UXrjn+0LiD5uWS0Vf9QsR2/hcN/B3S5qXA8348JhO1buACiaMopZ3uWTZe6dOp/INkn
	 dPj7ELnUN/SHSsFEpzTTPM1IwEbDftK7htp7H46G+9PqjHIOJ90m3wvDoebpHlvkwRioO
	 sqUxD3f18P2WMH1fu+Y984bNOrQdAjKj2otYidvA/BnuGmvpr4I5hF7UHXl3EQlVriI4G
	 O73CZHXhC6Ldcn33WLQB4xs3eTo54ODWYd6/M1q76/UsuHlNz1AB6WsvTvlqGUuFlXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F+r7TGrH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35DF5606A32D
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 01:50:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F+r7TGrH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A6BC1F00897;
	Tue,  1 Dec 2026 01:50:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796089856;
	bh=y1r9v9ejm/K8Ow8P01Z6/m2/nb7jDdBm79mi61sUH4A=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=F+r7TGrHzAMFKVpG91BtBVbfRNSENQ45S9PnZZSSW0tM6w9A3xG/AgtcmkbNXGVc1
	 dcxmqVconMqLF7k5MdF3zYCqwL8kMM6xwyzKQ6RNJ8N8cECVHfcIfaP6Wygi/ipagZ
	 hyRl7shRcAyc954iQkYeJyfq1qeX10JsjloNpmaqth6r3LBplAl7AX3kT+UAwpLWia
	 eVZ+PgoCdKQ9QyjM8KKhU25mjEkNFbCieagG5x0iVQWrxEJqy4fQYPDTlL0/P372LQ
	 hzXu/GcvjaBAkWxAveiwGZRz1i4uD60bX+L+0UQe/Wd4SNhyKfiVM3i7FqCadFWpkC
	 70aERiVas/gxg==
Subject:
 Re: [PATCH net 09/14] net: phy: as21xxx: Reject odd IPC payload lengths
From: netdev-bot+sashiko@kernel.org
To: cristian.ciocaltea@collabora.com
Cc: ansuelsmth@gmail.com, andrew@lunn.ch, hkallweit1@gmail.com,
 linux@armlinux.org.uk, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, kernel@collabora.com,
 netdev@vger.kernel.org
Date: Tue, 01 Dec 2026 01:50:55 +0000
Message-ID: <179608985578.3146.12784918968376120755@kernel.org>
In-Reply-To: <20261130-as21xxx-fixes-v1-9-1bd2eae6ccbc@collabora.com>
References: <20261130-as21xxx-fixes-v1-9-1bd2eae6ccbc@collabora.com>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The commit message and its `Fixes: 830877d89edc` tag present this
  patch as a fix for a live defect: an odd `data_len` drops the last…

--

net: phy: as21xxx: Reject odd IPC payload lengths

This patch adds a check to aeon_ipc_send_msg() that rejects payload
lengths that are not a multiple of the 16-bit IPC data register width.
The commit message says an odd length drops the last byte and that the
firmware then reads stale register contents. The patch carries a Fixes:
tag for the original driver commit.

> The IPC payload is transferred through 16-bit data registers, but
> aeon_ipc_send_msg() advertises data_len bytes to the firmware while
> writing only data_len / 2 registers.  For an odd length the last byte is
> silently dropped, and the firmware reads whatever was left in the next
> register.
>
> Reject payload lengths that are not a multiple of the register width.
>
> Fixes: 830877d89edc ("net: phy: Add support for Aeonsemi AS21xxx PHYs")

[Severity: Low]
Can any in-tree caller actually pass an odd data_len to
aeon_ipc_send_msg()?

The function is static in drivers/net/phy/as21xxx.c. Every caller passes
sizeof() of a local u16 array, so data_len is always even:

drivers/net/phy/as21xxx.c:aeon_ipc_get_fw_version() {
    u16 ret_data[AEON_IPC_DATA_NUM_REGISTERS], data[1];
    ...
    ret = aeon_ipc_send_msg(phydev, IPC_CMD_INFO, data,
                            sizeof(data), ret_data);
    ...
}

drivers/net/phy/as21xxx.c:aeon_dpc_ra_enable() {
    u16 data[2];
    ...
    return aeon_ipc_send_msg(phydev, IPC_CMD_CFG_PARAM, data,
                             sizeof(data), NULL);
}

The callers added later in the series also pass even lengths.
aeon_restart_aneg() uses u16 data[3], which is 6 bytes, and
aeon_set_top_speed() uses u16 data[4], which is 8 bytes.

So the new check never fires on any current path. It looks like
hardening against future misuse rather than a fix for a reachable bug.

Could the commit message say that no existing caller is affected? Should
the Fixes: tag be dropped so this isn't picked up for stable as a bug
fix?

The commit message also doesn't say why odd lengths are rejected instead
of rounded up. The receive path in the same function accepts an odd byte
count and rounds up:

    for (i = 0; i < DIV_ROUND_UP(ret_size, sizeof(u16)); i++) {

Could the commit message explain why the send side rejects odd lengths
instead?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261130-as21xxx-fixes-v1-0-1bd2eae6ccbc%40collabora.com
