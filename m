Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797897422;
	b=DrOs7AnPg0Ca0j1dL29cyesR9Z0V5nfa3SqvLGNIz1+mHFGy9k/g4u8o7wXjflSaqTBj
	 JoE0zSfR9jLuJCXhoeURF6aeikvZyjHax1bevrHLYuqlKoAybn3mx5RqBzxIF0dTcNuPv
	 7tekpnVKHQJQ8JOPEZ7zmAg+d8QNhRojOPF9RaOHb6dLcFVIEBN7g5y4cVITNqEEru2DG
	 mrivGYaLl8tKX7txFTI6/y/zDR/pbc4DxWQs1VgNau2z8oYBObdTwPA8/9FyMT3DC3LVu
	 08/5cKQp0aOJ0sKa0HCjUU/rb13B2FjFGYsHrkMQHXmOqvmL1ToYIsHS6fa/ieZ4SIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797897422;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=91lHZmDFaMlopm7M705XwoChelcSOabO2ylk2Ni8Gso=;
	b=ElgY+DMX1d7IyjCvofw8Lp5WsTJk4EXE7hyI7gRjH5eRZcEgMn9QxdgHvQcH1SmEImVi
	 ecAsscp3FcEYYopzsyQDUv80GILYFOA0FsH0+fbVaA2v5Gy/B1UygQX9sD9moUABf00QO
	 yndmFcVsi7rzva8/S4O+kdBtjmguMtnEQxJVvM8g9EZKzTV3y2fzyctM5qXPMsKxj6UKB
	 BrjhlYmLPJDSSNASbng5M+xf7OneSUUM5kw11RuS6wLw/pk9WW3u7FdKJLUsoRxNDgKfb
	 Kr1K79/dCZz5L3v3XxfVCw51aVVd6C39CW11PN4NQnNQadgpLJWsi+0WBmNv2KB8Oxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dLOhMMDi;
	arc=none smtp.remote-ip=209.85.160.50
Received: from mail-oa1-f50.google.com (mail-oa1-f50.google.com [209.85.160.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31AE8606A338
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 23:57:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31AE8606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dLOhMMDi
Received: by mail-oa1-f50.google.com with SMTP id 586e51a60fabf-509e025aae0so483777fac.1
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 15:57:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797897421; x=1798502221; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=91lHZmDFaMlopm7M705XwoChelcSOabO2ylk2Ni8Gso=;
        b=dLOhMMDiHf9Asy6rKRf5eNrtRQMUbn4k0zqd+G8EUU/ahi9xbG8QKhs3WkwbJkHDjw
         AmCyKwBaYYUp3ZfTahNoHXyQs7TLnh77lJ4za4Z8NScxlgd7BEZn6HdQrrCKC035AE2w
         ek82RD4h5+NsaAE8hHYHNgGbAR63za8dblmBolcfcnVtcqshRBnPRf5Fff73gQuBn6+Y
         pMmtSpQ4riT6uTl0h1750stdWchLsGd8SI5/L8jmEr+R8C3bzigoAg5iYrBYMJnkTxMu
         BK6a/zrNcz5Z68ERB/OBtzEtd7lGK5nZi9eDjUNHdZ0Swh5OqkCf4j7irRsxQOhz6kEt
         msXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797897421; x=1798502221;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=91lHZmDFaMlopm7M705XwoChelcSOabO2ylk2Ni8Gso=;
        b=M881FfMv2jaYSS3cs1R1FJW4eiRXTb6mt0BMpGrvswUo8z5GCNFl6sjNUFCky4+bhd
         LpFlIisxpaL/vMk1PI4hREKMPUPJuWEI16mp4OzltfKGn02tI68ZY0wr0aaoh8D1hsH2
         EwnwQAF0+co3e2Ec0JYVim3m37OPdy9ALAwZ+a7yfPEAnmphrZdJqKgQBN453ytZjKhx
         4hLPk1DlDo/lMdgUPIpEclLTuLS0BXjOji8XEZ7FWKEaHBcITqzBfHxI7+L5p8TLd6x5
         FIZoK0knWIWV/wq4tdoOHtIzNXGB7IHjtZ32GCN1iPPK584cwmL4p4AeAaZa+JF7FcTa
         Ds9g==
X-Gm-Message-State: AB4q+uFrHvOxOBEv6sPGsmjJfoRhSX7EB1gWW4QHNzHSxuI9H/PJQO/P
	F/SV1xV3eWC/LIljDUErCxHwxvhDS6Pw8op5Toj3WcvzVjKvbk8LyjIF
X-Gm-Gg: AZFdTZdL2Ud3JJIQH/rYPZ2ZWNo5GkOd88Mf9tZAw2nI7ZisUjYuJnAXG2No4bpNX3x
	raRIZWUsRuG2YP8Dx1JwKpc6Jbaz88mKT333RhGH3hbnU0Y64WsvF4lWsugie1u4nG60ZcouG++
	LE+CJADIY6v2NZIEypqCdU9YMTnuIkH7zOX6a1un5hnWzFoVR2vgTpY2Jx4tqG6hdy9Hb8JygoM
	wvOehePfHhu+KaiPhSp0aP1Fuhc9tC4r2DwSs50FM6dacEFFxTGcG5cHfHNMvLOmt4IFuCHgRCj
	ef8pbDMw6b9bbQJE7kWKqbrC6gfrPyVsenop4cHEY1MLAgSb+Qjr85FFyrR42IsPv15ljqsE09q
	kcrnr2vi4fvMgani4YYrP2gmJ7Iyxtbr2DkNz5Vra1hqUxTxGQaLZLr/PwWBOWgXUn5wNkH7fFW
	scFm1igPlgo/alLk5xbdWNh5jddYV8M8dDSK9fzPJqnpiIEws+Zh0q/05XLcH2ERLlhtA3VoaSc
	OURxrinGocnNWRIFHrhrZFSXhtAmNaakPOBd5eIZex2h00PRWkD3OXPm4tlQvD2AqTXuUAzg6YE
	b4y9PCqc1Ns8B68LO0UO5bTOxakeHutfZqbIZX2qcL8wlrsKSCjEv29MeA4Ycb3M/J6bPrBJ/cg
	ZSV8/2DlNWD07r9Hi/vmdBxZYrf2a5JUWgh5RHFY=
X-Received: by 2002:a05:6808:c10f:b0:4fb:c2dd:c7a5 with SMTP id 5614622812f47-589a396f4f0mr235210b6e.31.1797897421088;
        Mon, 21 Dec 2026 15:57:01 -0800 (PST)
Received: from Ai-Server.localdomain (131-193-35-125.cs.uic.edu. [131.193.35.125])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-589c14881c7sm47918b6e.7.2026.12.21.15.56.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 15:57:00 -0800 (PST)
From: Luyao Bai <bailuyao1997@gmail.com>
To: Saeed Mahameed <saeedm@nvidia.com>,
	Leon Romanovsky <leon@kernel.org>,
	Tariq Toukan <tariqt@nvidia.com>,
	Mark Bloch <mbloch@nvidia.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Michael Guralnik <michaelgur@nvidia.com>,
	Simon Horman <horms@kernel.org>,
	Shay Drori <shayd@nvidia.com>,
	Jiri Pirko <jiri@resnulli.us>,
	Jesse Brandeburg <jbrandeb@kernel.org>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>
Cc: netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] net/mlx5e: Fix unbalanced fmsg binary nest on dump create error
Date: Mon, 21 Dec 2026 23:56:57 +0000
Message-ID: <20261221235657.1021300-1-bailuyao1997@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

mlx5e_health_rsc_fmsg_dump() starts a binary pair nest with
devlink_fmsg_binary_pair_nest_start() and then creates the resource
dump command. If mlx5_rsc_dump_cmd_create() fails, with -EOPNOTSUPP
when the resource dump menu of the firmware does not list the requested
segment type or with -ENOMEM, the code jumps to free_page and skips
devlink_fmsg_binary_pair_nest_end().

fmsg->putting_binary then stays set. Since commit d17f98bf7cc9
("net/mlx5: devlink health: use retained error fmsg API") the callers
ignore the return value and keep writing to the fmsg (before it they
returned the error and the dump was abandoned), so the next nest start
or end records -EINVAL in it and the whole dump of the tx or rx reporter
fails: "devlink health dump show" returns -EINVAL, and no dump is stored
when an error is reported. The other failures in this function do not do
that. Without resource dump support it returns before the nest is
started, and when mlx5_rsc_dump_next() fails the nest is ended, so in
both cases the rest of the dump is still produced.

Start the binary nest only after the dump command has been created, so
that every path that starts the nest also ends it.

This was found with an experimental script that looks for error gotos
that skip the release of something the function has already acquired.
We wrote it for a research project that turns review feedback on
earlier kernel patches into search rules. The hit was then checked by an
AI code review agent, and I confirmed it by reading the code.

I have no mlx5 adapter. I tested in a QEMU guest on
v7.4-rc7-58-gdb76e4b3b62c with a test module that registers a devlink
instance with a "tx" and an "rx" health reporter whose dump callbacks
are the unmodified mlx5e_tx_reporter_dump() and
mlx5e_rx_reporter_dump(), on a hand-built struct mlx5e_priv with one
channel and a struct mlx5_core_dev whose resource dump context is
zeroed and so knows no segment type, so that mlx5_rsc_dump_cmd_create()
returns -EOPNOTSUPP. For each of the two reporters a dump of all queues
was requested over netlink (DEVLINK_CMD_HEALTH_REPORTER_DUMP_GET), and
an error on one queue was reported with devlink_health_report() and the
driver's dump callback for that queue (mlx5e_tx_reporter_dump_sq(),
mlx5e_rx_reporter_dump_rq()). Without this patch all 4 fail: the
netlink requests return -EINVAL and no dump is stored for the reported
errors. With this patch all 4 produce a dump, in which the resource
dump sections are present without a "data" field. Only the
-EOPNOTSUPP failure was run; the success path was not, there is no
device to answer the command. Not tested on real hardware.

Also build-tested: x86_64 allmodconfig with W=1 and sparse (C=1), no new
warnings.

Fixes: d17f98bf7cc9 ("net/mlx5: devlink health: use retained error fmsg API")
Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
---
 drivers/net/ethernet/mellanox/mlx5/core/en/health.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

The fix and this changelog were drafted with an AI coding assistant and
checked by a separate AI review pass; I reviewed the analysis and the
change before sending.

About the Fixes tag: the skipped nest end is as old as the function
(5f29458b77d5 "net/mlx5e: Support dump callback in TX reporter"), but
until d17f98bf7cc9 the callers returned the error and the dump was
abandoned with -EOPNOTSUPP, so the open nest had no further effect. I
used d17f98bf7cc9 because since then the callers go on writing to the
fmsg. mlx5_rsc_dump_cmd_create() writes nothing to the fmsg, so moving
the nest start below it should not change the output of a successful
command; I could only check that by reading.

The test module used for the reproduction above is not part of this
patch; I can send it if that is useful.

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en/health.c b/drivers/net/ethernet/mellanox/mlx5/core/en/health.c
index 45574f8b10eb..52c52736e408 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en/health.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en/health.c
@@ -193,14 +193,14 @@ int mlx5e_health_rsc_fmsg_dump(struct mlx5e_priv *priv, struct mlx5_rsc_key *key
 	if (!page)
 		return -ENOMEM;
 
-	devlink_fmsg_binary_pair_nest_start(fmsg, "data");
-
 	cmd = mlx5_rsc_dump_cmd_create(mdev, key);
 	if (IS_ERR(cmd)) {
 		err = PTR_ERR(cmd);
 		goto free_page;
 	}
 
+	devlink_fmsg_binary_pair_nest_start(fmsg, "data");
+
 	do {
 		cmd_err = mlx5_rsc_dump_next(mdev, cmd, page, &size);
 		if (cmd_err < 0) {

base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
-- 
2.43.0

