Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798116782;
	b=iNtEMl5jmPSEvBnnIOqSR/JrM8vG7LicrXmkYNKij9NIJ2jPaTVnjxTmUY9z6vpHfgVm
	 hEJE2lErxN4uo55VvHF60McfOPI/6CVQ7za7kyD3gf/vbzpeUbdq2fNcUJH3f9dASBT9R
	 l8GaiDktLUUwrWd1mpk5/1XaSjh1wA+ejaJW3vh6bLa03mf0bZVIWSvp6Ux2zj9lbybJL
	 FU8Q5P5YFL5ctamKZz9HHqIEdwDKKqRtEpPTnhT2QFgStYRWj8PFGX+lT+Aw3nANKkQaC
	 6/h1OE85GxkqjfB75lSLOnYdlwD6PRjSdAEXfWix8SrJXp63KXqey9//Cw6U5gJpIYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798116782;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=mVfEJmZzi/mN5YzQS9nMw4Brz6Vj8d9cWa9A6HlRp9Y=;
	b=5PrGzQkyc6Ok7fPRM+p37zbfU+m3pySsPn1odtB68rTgQnLrZaqz+xvPOZOH8Ms/Pqla
	 Pkh+a6pKjWeO8i+y23p75edHiupLRfDE+gfLbDMRu9uLoStOAZFN0qodLOBIMl5tKegZB
	 0n9UDHcuwxEn4P0jKUs+xzjT5y0vS+a6QM+2d2OMWy6JDSJtksIUCGru0+g/oJ5H0FTRR
	 78ktc0A04edSTzbBRym+0E84DjIs2nFQfEC5GdTvXtvFSYmmh5lOduxEHGFic6hjiDCy1
	 yncOq1qSUQsiG/3WFrodcOpZrv7e1beqeGKIe8zxJA2L1f+tTFbK4FkQmp2HFXQueYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L+Q509RG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38016606A333
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 12:53:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L+Q509RG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D6431F000DD;
	Thu, 24 Dec 2026 12:53:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798116782;
	bh=mVfEJmZzi/mN5YzQS9nMw4Brz6Vj8d9cWa9A6HlRp9Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=L+Q509RGGkMowGkbn9mIi0x5uuG1d4h2i/TtBj7X65Q9fc4yodZNLXy4yV2FLRlPS
	 SpV4Muzug89sLiywfaSReMKzLlA30sA75VOwlxH2wufXzsR8kHNs6316noe4dsA70E
	 5A+gLUod/y9ivlrz049O8plooU03uprdlCnYdWCp5ayu7+gkB+9nuGrCj2bQXFt7N3
	 jk6MCfN4ht9MXQLvRbGylNksCLmC3AieidmaEHiiKjZXx54Vt4qvlYoD93chgFO6qT
	 tvCsV7Q7g64rP8mKe3PTaj7x7/L0foOBPeOr45Ez1PUlRTqpjd6EYrXqHFu9xpbXoO
	 Nj1HQi/SgRCmg==
From: Sasha Levin <sashal@kernel.org>
To: Shahed Shaikh <shshaikh@marvell.com>,
	Manish Chopra <manishc@marvell.com>,
	GR-Linux-NIC-Dev@marvell.com,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org
Subject: [PATCH net v2 1/2] qlcnic: fix RTNL deadlock in 82xx PCI slot reset
Date: Thu, 24 Dec 2026 07:52:58 -0500
Message-ID: <20261224125259.3896312-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224125259.3896312-1-sashal@kernel.org>
References: <20261224125259.3896312-1-sashal@kernel.org>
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

qlcnic_82xx_io_slot_reset() takes RTNL and calls qlcnic_attach_func(),
which calls qlcnic_up() if the interface is running. qlcnic_up() takes
RTNL again, so PCI error recovery of an 82xx adapter hangs, and so does
everything else that needs RTNL.

Call __qlcnic_up() instead, which expects RTNL to be held.

Found by code review. The hang was reproduced in an x86_64 VM on a
modified kernel: a test harness added to the driver registers a stand-in
SR-IOV VF without QLogic hardware and calls qlcnic_82xx_io_slot_reset()
for it, with the PCI and firmware steps of qlcnic_attach_func() skipped.
lockdep reports the recursive locking, and the next "ip link set" blocks
as well. With this series the call returns and lockdep is silent. The
stand-in is already marked up, so __qlcnic_up() itself had nothing to do.
Not tested on QLogic hardware, with a real slot reset or with selftests.

Fixes: 50d65d78897f ("qlcnic: protect qlicnic_attach_func with rtnl_lock")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/qlogic/qlcnic/qlcnic_main.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/qlogic/qlcnic/qlcnic_main.c b/drivers/net/ethernet/qlogic/qlcnic/qlcnic_main.c
index 6c48cdaf25c0f..ecd2b1c5da968 100644
--- a/drivers/net/ethernet/qlogic/qlcnic/qlcnic_main.c
+++ b/drivers/net/ethernet/qlogic/qlcnic/qlcnic_main.c
@@ -3803,7 +3803,7 @@ static int qlcnic_attach_func(struct pci_dev *pdev)
 			return err;
 		}
 
-		err = qlcnic_up(adapter, netdev);
+		err = __qlcnic_up(adapter, netdev);
 		if (err)
 			goto done;
 
-- 
2.53.0

