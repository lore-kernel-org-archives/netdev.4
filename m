Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797597435;
	b=3I2miLpvcnc7+FWb6Tb7JRBlbUYRfjKr6SNqloi1v2s9wtpia44XusokGPUN0TFePQRz
	 AQQ2aLHoEt4ZEdAz8JluoIta9MjVKe00CYFxbLD3EgFO3uGpNif9O3tMdLlGk87VTl7jA
	 QFApzJsSMBOsdg2eWOQJkDfUm7y6OadpDU7VIyZQPkT74/f26e2muD6d+P3SY1StPMlf+
	 eSOFJ0Bqo77Zq2B/po1wWc0wVX0GSwUdfmfjdsALdXEqsxz5RQMrZQ8eIUc9PqInkBgu9
	 ASEyi0x6UXi4NjUogMBFrFVjX7yXjak2WbEblAIoodzFZaW3Y61AliTNv2dajlSzkfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597435;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=c07n0Qd4DXhCyi15KpN5pmvp3LVzfDf9ux8Gj+VJcS0=;
	b=2d0O6haFxQinoqDNrgWyuuyU3R7YiPw7XurOsV2aH28MpwWpArQ61HnaHSHZv+S7uBHn
	 cBpsyKKNrOiGq1/EpdxGJ20cfGJ/goMpzVHTn7s24A+uJ8PrQ6LQzbP4c051vgERjvPBL
	 hGq/uD6lxYB4FJq3/wLpWZWoHrqVnhAouhckTwJFEi70S6K5SW8bvci0CmAvq73A0mnkl
	 TF2fXp6kBouA+WYgUP7VZuZ7PFUHGelWKCWJpvXetGtEFp4wLHeXCRkzMKjPZ6CoVaLYJ
	 UV36niHVz3eEjKsufZLkoTihmO3DfCN4rNDHlIk4LUNAc3QzaFCjWcwHz5G8ufy4HOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=GmKTVcDz;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53F40606A339
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 12:37:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53F40606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=GmKTVcDz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=c0
	7n0Qd4DXhCyi15KpN5pmvp3LVzfDf9ux8Gj+VJcS0=; b=GmKTVcDzgSDld9ArMc
	gTwf25bZpOZBU1+hvcotbMm2Ny5peodJFMiclVLSEQZ7QBQAGFmcvs/QSrxTfKPc
	pYa9CH5ZRUiIzhk/R+w/krlKEfTdfIEhKz4u5cHF4a4aMLUMGXfii/hrXcsWIVzY
	WEB/fSWSSqGGSgIwNFMtn0tP4=
Received: from DESKTOP-0ABENPP.localdomain (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgDHD7S_KCVrHZ8SMg--.6186S2;
	Fri, 18 Dec 2026 20:36:22 +0800 (CST)
From: cheng-zhongliang <codelogic@163.com>
To: netdev@vger.kernel.org
Cc: bridge@lists.linux.dev,
	cheng-zhongliang <codelogic@163.com>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Subject: [PATCH net 1/2] net: bridge: honor fdb_local_vlan_0 when adding an existing VLAN
Date: Fri, 18 Dec 2026 20:36:11 +0800
Message-ID: <20261218123613.12752-1-codelogic@163.com>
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
X-CM-TRANSID:QCgvCgDHD7S_KCVrHZ8SMg--.6186S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7uFyrtFy8AFW5ury5Xw13Jwb_yoW8KrykpF
	ZFgFn8KrW0qFyxKw4vyF48Ary0ka1kGa1DWr1DKr1Fvw15XFn2krs09asrZF18WFs5G3y8
	Ar4Y9w10yF4DCaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pifHUDUUUUU=
X-CM-SenderInfo: pfrgvzprjluqqrwthudrp/xtbDAQZfP2slKMZ+-wAA3G

Adding a VLAN to a bridge port first creates a bridge-wide VLAN
context. Adding the same VLAN to the bridge itself then goes through
br_vlan_add_existing(), which installs a local FDB entry for the bridge
MAC on that VLAN regardless of the fdb_local_vlan_0 setting.

Skip this FDB insertion when fdb_local_vlan_0 is enabled, as
__vlan_add() already does when creating a new bridge VLAN.

Source inspection identified the missing option check in
br_vlan_add_existing(). The issue was reproduced on an unmodified
kernel by running the following commands in a fresh network namespace.

  ip link add br-fdb address 02:00:00:00:00:01 type bridge \
      vlan_filtering 1 vlan_default_pvid 0 fdb_local_vlan_0 1
  ip link add dummy-fdb address 02:00:00:00:00:02 type dummy
  ip link set dummy-fdb master br-fdb
  bridge vlan add dev dummy-fdb vid 100
  bridge vlan add dev br-fdb vid 100 self
  bridge fdb show dev br-fdb

Tested both builds on the same net baseline in QEMU. The original
kernel showed local FDB entries for the bridge MAC on VLANs 0 and 100.
With the fix, only the VLAN 0 entry remained. The new forwarding
selftest failed on the original kernel due to the extra VLAN 2 entry
and passed on the patched kernel.

Fixes: a29aba64e022 ("net: bridge: BROPT_FDB_LOCAL_VLAN_0: Skip local FDBs on VLAN creation")
Signed-off-by: cheng-zhongliang <codelogic@163.com>
---
 net/bridge/br_vlan.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/net/bridge/br_vlan.c b/net/bridge/br_vlan.c
index 6f6b574a3..8edad237b 100644
--- a/net/bridge/br_vlan.c
+++ b/net/bridge/br_vlan.c
@@ -771,10 +771,13 @@ static int br_vlan_add_existing(struct net_bridge *br,
 
 	if (becomes_brentry) {
 		/* It was only kept for port vlans, now make it real */
-		err = br_fdb_add_local(br, NULL, br->dev->dev_addr, vlan->vid);
-		if (err) {
-			br_err(br, "failed to insert local address into bridge forwarding table\n");
-			goto err_fdb_insert;
+		if (!br_opt_get(br, BROPT_FDB_LOCAL_VLAN_0)) {
+			err = br_fdb_add_local(br, NULL, br->dev->dev_addr,
+					       vlan->vid);
+			if (err) {
+				br_err(br, "failed to insert local address into bridge forwarding table\n");
+				goto err_fdb_insert;
+			}
 		}
 
 		refcount_inc(&vlan->refcnt);

base-commit: 210f0db78707eca357ab77be475bb32593532aa6
-- 
2.43.0

