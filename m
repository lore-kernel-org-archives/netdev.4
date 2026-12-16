Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797451412;
	b=w78Qby4FXUB7X9XQGph0bVvzDgOrpkOYiw/KV5AaZUTX9CwjPa3AQzQ1PgwWOnNNXN0j
	 Lzr5eZtWV2uutksdzUPLZy04hdWCKJ9rY6xsd/wzCE2KsUse+xK4j48aZL3AlW2WXfvwk
	 mX7IEL1e8s/2aAF4nvuUHQXCUQWG0PqWXL0hD/af9+wbyKpY9/kyQ4E6pgXA5odGKPiQE
	 uyCG7j+e+cB5bUkzFcLYiKvaMBTixIKJdLknhdOkDTDjReYdMrV1q7Lqza+JYFmrFOA0y
	 ftOAdGs68/xZbdHqAhVAo8p/CSmX4tvk1/soG2vp5feD42gunpE030lU1u8VkMyEEKQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451412;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=I+EdSLOc0+Ghzyo66l7WkGTEIjwZUPiLYbtGrTIOAVs=;
	b=L3u5xgAmIMOd/UVR5epKy5PmfwnljQq9r4jKyIUqTYQiI8APg0GlT+BR0DPDLZMYLjsR
	 QPGs820eJZ/+yJimjoe9BKrHSuJNCMeTWpz2e+FUZ3j4pcfG+YrNf6gTSxiXemEM9G2Cp
	 qCJ8hGSAFwBI/4F82xqwnHGRJfQ1Q06YT8IjBIPmb8JN8dhpaFvBSPDbxXdel9UHOyq60
	 33mFYMoBAWJwWsPno/Xd4hkMOfSa0w9yBw0B2yBOK1lgAhuUeuW8S2Lv/M6A7PFY9YeQc
	 kSaT9p6hIYUxvpjJAJ4asOdUr+JCEQ5F8XP25LEknoK5IBw09RRIvp4UJgbm34GAeYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W4KB5INx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1567460A3838
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 20:03:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W4KB5INx
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797451411;
	b=WIE+JGfqljuJ4tXnU3X7M+gvnrje5ymHDHon5YCk7W7z7KcAA4/WhG1pOtDg21YtsHjt
	 CzO8F02Ng69SGERRwj5qHZy8288B6/u0FKpXNAwlG69NfEq1G0fmEI5ao51lR59/64vjM
	 9+T2I7rpbSPzUUwbO1A4/PwvTWO3zzuip3CeHk0ABULeOsmnFAoEllDd7EmBON8W/Z/3X
	 1VFe7bTsFUU9yUZczxNick0dze2OFFw74eb8kjzvO4SntHIHhFcNip+JpO8EMShq1TrBA
	 W4kv3dK19MNT64Sxq01GOoKmGUO+KxJtSB7hQw87gWNIY1X/saduT5UhVrpT0xQzOWw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797451411;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=I+EdSLOc0+Ghzyo66l7WkGTEIjwZUPiLYbtGrTIOAVs=;
	b=voOmSae6XrK1scYpqog0fW7Y4vd+4dNwlYgA1aMIAHGTxZs4MEAjMGlNFv5Q+vsgIHx2
	 mK0bYx9G/RWJyvNODBm7QBung66D+w/WV0UpDQFXJDI/q1SGbWUztP8j7g/Scjq9wNaZH
	 2R6+knbTO+xahSfBSCV7TCAK04Iq69KTNYE72bu1/b2VNyAFZtVJcDuItHkiquR4cuwP4
	 xcG/BdIoJG8Qvv6mlF3si1TGccpEN+O5L2AnZBy7gCyXDfUIpaELAxlh9M3Uv2hB/RmSH
	 445Ko3dGOueC/rgY15cc7h7xWQIlqs3nNTUBU6xZW/o7L9NreTWyGTbbYvapuozFIQA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 97FD21F0157E;
	Wed, 16 Dec 2026 20:03:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797451411;
	bh=I+EdSLOc0+Ghzyo66l7WkGTEIjwZUPiLYbtGrTIOAVs=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=W4KB5INxSl6MZ3qem67KfUrHECax2L+C49+t67JoLdOo0E0Cu/1r+s8UyHBw4eMpz
	 DRmC15ZAMiKgpAVU5rnN/RotP8fnw2/RvSZ7Xx3eUCKu46Z6nA34uq2OoDtQuSLNPq
	 kpCUbUy/V0ItM5B52XhhxJSs5MGPe85m3dDTDVhSxDHc0Ek75XjTNu0bCDOlqAjpjE
	 l5VqAt6l3gMHldaKTc8tyoIpABzdMN3utHyV+GVIKHaG1wy7EEoJa8iHu7XPP/MSHH
	 B5wl/4G+UETOpPCK+czQjgC0X8YxG45zgk4UiBnwliVeRUIjjPbtIvPAtMsXx+nPOb
	 WmF3BxC2Aya+w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 241D954897;
	Wed, 16 Dec 2026 20:03:30 +0000 (UTC)
From: Zijie Zhao via B4 Relay <devnull+zzjas98.gmail.com@kernel.org>
Date: Wed, 16 Dec 2026 14:03:30 -0600
Subject: [PATCH net v2] net: mvpp2: don't arm stats_work from ethtool
 get_stats on a down port
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261216-kbug-l2870-v2-1-6b497121cb77@gmail.com>
X-B4-Tracking: v=1; b=H4sIAJHuImsC/22NzQ6CMBCEX4Xs2Zr+qBBPvofhULoLrAI1LRAN4
 d0tePU4k2++WSBSYIpwzRYINHNkP6SgDxm41g4NCcaUQUt9UVqdxbOaGtHpIpfCGSRUpkBjEdL
 gFajm9y67w0AjlL8yTtWD3LhpNqzlOPrw2S9ntcP/7LMSStR57lBKe6ok3precnd0vodyXdcv2
 56XO7sAAAA=
X-Change-ID: 20261215-kbug-l2870-c3ded138d3ad
To: Marcin Wojtas <marcin.s.wojtas@gmail.com>, 
 Russell King <linux@armlinux.org.uk>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, netdev@vger.kernel.org, 
 Zijie Zhao <zzjas98@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797451410; l=2461;
 i=zzjas98@gmail.com; s=20261209; h=from:subject:message-id;
 bh=cD25ngOxA+o+BCDNBtWXTcmPkCrG7TkZxk24v+cswUk=;
 b=QqcmBdgTjlOMChl5dbp6jieouIa2TWLnfw4NA7NXAa+YgBSSzaQlT6TrL/w7AxHYl6wFqnWgy
 4uhOO/Nil5dA/H8byQMK2/STSYpPIG0b5XKbGICftccGUm908/0obqs
X-Developer-Key: i=zzjas98@gmail.com; a=ed25519;
 pk=HjBxYGLAafapgD/ZkFAPuZPQft4Em3KsG+24pbfhdm4=
X-Endpoint-Received: by B4 Relay for zzjas98@gmail.com/20261209 with
 auth_id=1816
X-Original-From: Zijie Zhao <zzjas98@gmail.com>
Reply-To: zzjas98@gmail.com
Content-Transfer-Encoding: 7bit

From: Zijie Zhao <zzjas98@gmail.com>

mvpp2_ethtool_get_stats() goes through mvpp2_gather_hw_statistics(),
which re-arms the self-rearming stats_work, even when the interface is
down. Only mvpp2_stop() cancels the work, so it keeps polling the
counters every second, and removing the device frees the port with the
work still pending, leading to a use-after-free.

Only re-arm the work when the interface is running; otherwise just
read the counters under gather_stats_lock.

Found by a static analysis tool.

Fixes: e5c500eb298a ("net: mvpp2: fix GOP statistics loop start and stop conditions")
Suggested-by: Miquel Raynal <miquel.raynal@bootlin.com>
Signed-off-by: Zijie Zhao <zzjas98@gmail.com>
---
Changes in v2:
- Fix the root cause in mvpp2_ethtool_get_stats() instead of cancelling the work on remove (Miquel Raynal)
- v1: https://lore.kernel.org/all/20261215-kbug-l2870-v1-1-f77cd00a4b0d@gmail.com/

The fix and the changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1):
  drivers/net/ethernet/marvell/mvpp2/mvpp2_main.o; no new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 drivers/net/ethernet/marvell/mvpp2/mvpp2_main.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/marvell/mvpp2/mvpp2_main.c b/drivers/net/ethernet/marvell/mvpp2/mvpp2_main.c
index 35adcee9aa24..c1cc9cc886ce 100644
--- a/drivers/net/ethernet/marvell/mvpp2/mvpp2_main.c
+++ b/drivers/net/ethernet/marvell/mvpp2/mvpp2_main.c
@@ -2142,8 +2142,16 @@ static void mvpp2_ethtool_get_stats(struct net_device *dev,
 
 	/* Update statistics for the given port, then take the lock to avoid
 	 * concurrent accesses on the ethtool_stats structure during its copy.
+	 * Only re-arm the statistics work while the port is up: nothing
+	 * cancels it once the port is down.
 	 */
-	mvpp2_gather_hw_statistics(&port->stats_work.work);
+	if (netif_running(dev)) {
+		mvpp2_gather_hw_statistics(&port->stats_work.work);
+	} else {
+		mutex_lock(&port->gather_stats_lock);
+		mvpp2_read_stats(port);
+		mutex_unlock(&port->gather_stats_lock);
+	}
 
 	mutex_lock(&port->gather_stats_lock);
 	memcpy(data, port->ethtool_stats,

---
base-commit: a6beb9999c18f98613e49465ff52132969d5f5e1
change-id: 20261215-kbug-l2870-c3ded138d3ad

Best regards,
--  
Zijie Zhao <zzjas98@gmail.com>


