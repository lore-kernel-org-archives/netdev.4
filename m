Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798885911;
	b=ZGCNDUUt/8CdQ8W4hvCdHmxaMYw+Zy7NKKrMf7N46MxDJFwQ0aYKWsbqxhgBuWTgMhIp
	 qDYrda3u4Ec9gsRa5WfxhhGWxs5auG0Avq6gb5DGGGp85w8gOYMGq07lw4oW1L2/8KaYH
	 vJBevTQ0fiU41vRmBqCRyFrWkJbgjy7cALbseJ9F21R/gaV5HrEHUk7ey9dXe7eiCMX8h
	 zkC4nXjyrjMBwbGWGrKwAjeK7AabHmVQfKCYPdToCZp9ybBx3w3+pudSzNpsHCqiE9vcz
	 Mug7mC6T2zjN9owZmb6Eas6zgeNBpiR7J24rqK338hTmjT7K5esrJJSNX6FLtqTA+7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798885911;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-ID:To:Cc:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=xWlMtfiiMQDHF4zkSvb1UGXmoYcFFWh+Laf/sJplZKI=;
	b=LNpKMM7UTMZQ60WCmKw2AoyooEAnyM4+M4cjccdCwtquxrnOflUsrqDsM7NsPzF1X74m
	 UKZdbUhamRipgXwCASKSQMligpgXhQI2QR10vLFyCJmnD+ZphHgrg58yvS/KjhZRRv2nW
	 epGymPimixHzfqFaXgQeCNITy6crzTU9BiVGQzQxW9EllFlvjLNLb9ZUhgzrc5F3D87kP
	 Qnyv9H/9u8XsMyVn0sMfOVSozqzQUaL2r8zbkML5Li85pZ9fVjIMWFMNsABDzyVNTGCIj
	 voCMvX9WqT66eOuWxcEOBzjzX4ffM01MgfG6dXSd9qXMH6F5pYeijShyhlJKmkzMtsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jk7ReDpn;
	arc=none smtp.remote-ip=209.85.160.42
Received: from mail-oa1-f42.google.com (mail-oa1-f42.google.com [209.85.160.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09EBE606A31F
	for <netdev@vger.kernel.org>; Sat,  2 Jan 2027 10:31:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09EBE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jk7ReDpn
Received: by mail-oa1-f42.google.com with SMTP id 586e51a60fabf-5222b1b30b6so5025195fac.0
        for <netdev@vger.kernel.org>; Sat, 02 Jan 2027 02:31:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798885910; x=1799490710; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xWlMtfiiMQDHF4zkSvb1UGXmoYcFFWh+Laf/sJplZKI=;
        b=Jk7ReDpntdoX70nr7A9puzExjdHzMlzA1Zn9BLpeH1APeZz/hA2FU4MjPFT3Zb0ILy
         dSqVnh7dUrcBBrLIYGSDxSuz9Ab2vubI06jIYGy0tMsfNKFwC+cyD2To8LDM5A+6bnRt
         c8Jslkn8FhS/4xZJg2cPRYyq1UzUQ+DDoUOdDRWwLTIIdoQ8fecZ955fxk1H6Sdw+nB/
         zTDnDlHkNZLeDrPHSiLOWPozDsJNUrHSgPr5jf3V1ilt3Z3y3Yu/ljwJ/5hWV/VpU0no
         vPVYpC4TPYu3NQKS8S2IVs62M9g0P6gK1RD7/SWxA3uyGhoSfnLHcBPLtlQMcuWJsSYC
         maHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798885910; x=1799490710;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xWlMtfiiMQDHF4zkSvb1UGXmoYcFFWh+Laf/sJplZKI=;
        b=RumCgFUVayGqsjEQnCX9HwQmQlHZPipVKJEL3Ek9LmbQdPwy5KPBWypmZ5nPgXpJKm
         aKF7/LxqUgzPP3UmFSlauvYTAiOBZgYbnQ42Rg7X/hXq9jCzebvtfjFWlOneFFiU/4DP
         EVd4XrdWeX1qEwThGBFP+MOr6ywj9+eqxucPbUM2dFBMAAKkqEk5tGJTVlNaD5zoMxwc
         RvGNMRQuMg84DTBJ+67/cgH1OurCfR7hC5z6y/WQnmyVVyZfLy7ohmnIEJGkSblurTh/
         UHAWiODpeq6fCxzm33xK210g2BJ2DZrQTtTmifnyChN1dQqyri0SDDv1sown9lKaCB1V
         PGWw==
X-Gm-Message-State: AB4q+uEZaaHnrCrCou7R4RiNGeE42Xlp1VcLZGIMbDBeaWl4x9iZIz2x
	b897xHXgBYuRzK3hmtyIfPgGM+mY04cOyya60ZlKeCZq3w1ucfamHd9xxKeyJY2IH5iLPA==
X-Gm-Gg: AZFdTZdD2prK6XyyBHqiXxqTt7/O3azlR1A+oYvDFy1H0yJ1VGhgQxhupfbRdqH2uQD
	867c5G3veHtj2LqQ1JeJd3gCKZdCFcTi9879SsXnvbeyge057W7W2oVStvwEEDNcV3dCSdw8OUA
	4oyr0HEsgM30p+DqeuOEANxRFnpXIqWVc9o6gztTr3OkHmViBY5jGIEMr0HGUnr3r/ef/uEWRu4
	sSCrHdQdBlWE9M9p2Iyb8RbsTl9kG3D+BQgcrC7Jd4HIA+CL6J+4XdmZuh04l5eibyrW/qk9ijj
	klZ3Ban6uJUlD+ojqlQFJIAURWtJfTIJ0JGIldfY/csVDDgj7i6is6A2zlu3QKugb9YDa0HfiR4
	Cqj6dhiOHMyT/eIFrpd6ePxVC8xB3RVMcCYEGscEJrBuyDbvhXpu9G0c2iGb8p5mzrciERqFgmY
	1OwKphj59VXfZOBbL/LwqynlDmtmAPpe2hUbt1B86P55Pl2QzxGL1yQD0kkVEGDmcdXM9nQ6eC2
	eyMwlbqoNtPZVcL221GSFiv++YDcheWbQ/GUtwLAWyPLNxFmWx74FDAMKsmEfdBs7uE6Qr3oRrB
	DFsBqfY0OEfgzPKttQ4OMHlR6ivmN0iyQLCamUf93EbojUKWbCTMQlNuiVSMOsiWSppGQ5MT3DP
	1nwPy5atIQfICCBIiOSUlF7zZjfF9hg6I5RdskCAQn9jbItCIlS+sn8XlnjW18W3Csi81BLwou9
	cXgTXyVo+LaiRBXo8PgUoCI1EdjC+qg7+XslX1cxOoODyxt2IxeKYyf6/pwwEmPoAQX/AcwQGuO
	Yt+kwFKyz8T/ytN/Jmhe9WpSujU
X-Received: by 2002:a05:6871:146:b0:4a6:f698:df8f with SMTP id 586e51a60fabf-51a783d9750mr29293219fac.42.1798885909801;
        Sat, 02 Jan 2027 02:31:49 -0800 (PST)
Received: from runnervmtxfie.ew3riwv2gpderfqibt5ghf0zrc.gx.internal.cloudapp.net ([135.119.108.58])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-521d45e3e31sm25109394fac.16.2027.01.02.02.31.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 02:31:49 -0800 (PST)
From: Yang Luohan <ylh440104@gmail.com>
Subject:
 [PATCH v7 net] net/ncsi: fix use-after-free in generic netlink query path
Date: Sat, 02 Jan 2027 10:31:48 +0000
Message-ID: <20270102103126.7003-1-ylh440104@gmail.com>
To: netdev@vger.kernel.org
Cc: Samuel Mendoza-Jonas <sam@mendozajonas.com>,
 Paul Fertser <fercerpav@gmail.com>, David S. Miller <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, Markus Elfring <Markus.Elfring@web.de>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

The NCSI generic netlink handlers obtain a struct ncsi_dev_priv pointer
from ndp_from_ifindex(), which drops the net_device reference and returns
the pointer without taking a reference of its own:
dev =3D dev_get_by_index(net, ifindex);
...
nd =3D ncsi_find_dev(dev);
ndp =3D nd ? TO_NCSI_DEV_PRIV(nd) : NULL;
dev_put(dev);
return ndp;

The handlers then use ndp (and the packages/channels behind it) while a
concurrent ncsi_unregister_dev() can remove the object from ncsi_dev_list
and free it with kfree(), which leads to a use-after-free read.
NCSI_CMD_PKG_INFO has .flags =3D 0, so the query can be issued by any local
user. The teardown comes from a driver removal path (for example
ftgmac100 remove or probe rollback). With KASAN enabled and a test driver
that unregisters the NCSI device concurrently, the following is observed:
  BUG: KASAN: use-after-free in ncsi_write_package_info+0xc62/0xdf0
  Read of size 4 at addr ffff8881037d80a8 by task ncsi_unpriv_pro/457
  CPU: 1 UID: 65534 PID: 457 Comm: ncsi_unpriv_pro ...
  Kernel panic - not syncing: Fatal exception
Fix this by giving struct ncsi_dev_priv a reference count and keeping a
net_device reference for each ncsi_dev_priv reference so handlers cannot
outlive the net_device:
 - ndp_from_ifindex() takes a reference while holding rcu_read_lock() and
   uses kref_get_unless_zero(), bailing out if unregistration already
   removed the object, and transfers its net_device reference to the ndp
   reference;
 - all netlink handlers release the reference on every exit path;
 - ncsi_unregister_dev() sets NCSI_DEV_UNREGISTERED, removes the device
   from ncsi_dev_list, stops work, channel monitors and every request
   timer synchronously, waits for all outstanding references to drain,
   then removes the packages and frees the object;
 - request timers are always stopped with timer_delete_sync() regardless
   of their enabled flag, closing the race with an in-flight timeout
   callback that clears the flag before accessing the device;
 - command transmit, reset, monitor and work scheduling paths check
   NCSI_DEV_UNREGISTERED so nothing transmits packets or arms timers after
   unregistration has started.
Fixes: 955dc68cb9b2 ("net/ncsi: Add generic netlink family")
Signed-off-by: Yang Luohan <ylh440104@gmail.com>
---
Changes in v7:
 - hold a net_device reference for every ncsi_dev_priv reference
 - make ncsi_unregister_dev() wait for all references and stop work,
   channel monitors and request timers synchronously before returning
 - always call timer_delete_sync() for request timers, even when the
   enabled flag was cleared by an in-flight timeout callback
 - reject command transmit and prevent work/monitor/reset paths from
   running after NCSI_DEV_UNREGISTERED is set
Changes in v6:
 - let the error code assignment in ncsi_pkg_info_nl() fall through
   into the skb free label instead of adding a backward jump
   (suggested by Markus Elfring)
Changes in v5:
 - assign the error codes at error labels instead of duplicating the
   assignments in each error branch (suggested by Markus Elfring)
Changes in v4:
 - fix a remaining "goto out" in ncsi_pkg_info_all_nl() to use the
   renamed put_ndp label (compile fix for v3)
Changes in v3:
 - add function context to the diff hunk headers
 - move the error code assignments into the failure branches
 - rename the cleanup label from out to put_ndp
 - extend the Cc list per scripts/get_maintainer.pl
Changes in v2:
 - use goto chains for the reference cleanup in the error paths of
   ncsi_pkg_info_nl(), ncsi_pkg_info_all_nl(), ncsi_set_interface_nl()
   and ncsi_set_channel_mask_nl() (suggested by Markus Elfring)
 net/ncsi/internal.h      |   8 +
 net/ncsi/ncsi-cmd.c      |  16 ++
 net/ncsi/ncsi-manage.c   | 116 ++++++++--
 net/ncsi/ncsi-netlink.c  | 108 ++++++---
 4 files changed, 193 insertions(+), 55 deletions(-)
diff --git a/net/ncsi/internal.h b/net/ncsi/internal.h
index 2c9d1f2..0b6df8d 100644
--- a/net/ncsi/internal.h
+++ b/net/ncsi/internal.h
@@ -6,6 +6,10 @@
 #ifndef __NCSI_INTERNAL_H__
 #define __NCSI_INTERNAL_H__
=20
+#include <linux/completion.h>
+#include <linux/kref.h>
+#include <linux/rcupdate.h>
+
 enum {
 	NCSI_CAP_BASE		=3D 0,
 	NCSI_CAP_GENERIC	=3D 0,
@@ -202,6 +206,7 @@ struct ncsi_channel_stats {
 };
=20
 struct ncsi_dev_priv;
+void ncsi_dev_priv_put(struct ncsi_dev_priv *ndp);
 struct ncsi_package;
=20
 #define NCSI_PACKAGE_SHIFT	5
@@ -317,11 +322,14 @@ struct vlan_vid {
=20
 struct ncsi_dev_priv {
 	struct ncsi_dev     ndev;            /* Associated NCSI device     */
+	struct kref         ref;             /* Reference count            */
+	struct completion   refs_zero;       /* All references released    */
 	unsigned int        flags;           /* NCSI device flags          */
 #define NCSI_DEV_PROBED		1            /* Finalized NCSI topology    */
 #define NCSI_DEV_HWA		2            /* Enabled HW arbitration     */
 #define NCSI_DEV_RESHUFFLE	4
 #define NCSI_DEV_RESET		8            /* Reset state of NC          */
+#define NCSI_DEV_UNREGISTERED	16           /* Device is being unregistered */
 	unsigned int        gma_flag;        /* OEM GMA flag               */
 	struct sockaddr_storage pending_mac; /* MAC address received from GMA */
 	spinlock_t          lock;            /* Protect the NCSI device    */
diff --git a/net/ncsi/ncsi-cmd.c b/net/ncsi/ncsi-cmd.c
index b3ff37a..2e6c47f 100644
--- a/net/ncsi/ncsi-cmd.c
+++ b/net/ncsi/ncsi-cmd.c
@@ -323,8 +323,12 @@ int ncsi_xmit_cmd(struct ncsi_cmd_arg *nca)
 	struct ncsi_request *nr;
 	unsigned char type;
 	struct ethhdr *eh;
+	unsigned long flags;
 	int i, ret;
=20
+	if (READ_ONCE(nca->ndp->flags) & NCSI_DEV_UNREGISTERED)
+		return -ENODEV;
+
 	/* Use OEM generic handler for Netlink request */
 	if (nca->req_flags =3D=3D NCSI_REQ_FLAG_NETLINK_DRIVEN)
 		type =3D NCSI_PKT_CMD_OEM;
@@ -393,8 +397,20 @@ int ncsi_xmit_cmd(struct ncsi_cmd_arg *nca)
 	 * corresponding response. Given NCSI is an internal
 	 * connection a 1 second delay should be sufficient.
 	 */
+	spin_lock_irqsave(&nca->ndp->lock, flags);
+	if (nca->ndp->flags & NCSI_DEV_UNREGISTERED) {
+		spin_unlock_irqrestore(&nca->ndp->lock, flags);
+		ncsi_free_request(nr);
+		return -ENODEV;
+	}
 	nr->enabled =3D true;
 	mod_timer(&nr->timer, jiffies + 1 * HZ);
+	spin_unlock_irqrestore(&nca->ndp->lock, flags);
+
+	if (READ_ONCE(nca->ndp->flags) & NCSI_DEV_UNREGISTERED) {
+		ncsi_free_request(nr);
+		return -ENODEV;
+	}
=20
 	/* Send NCSI packet */
 	skb_get(nr->cmd);
diff --git a/net/ncsi/ncsi-manage.c b/net/ncsi/ncsi-manage.c
index c5cf2ca..16819d6 100644
--- a/net/ncsi/ncsi-manage.c
+++ b/net/ncsi/ncsi-manage.c
@@ -25,6 +25,16 @@
 LIST_HEAD(ncsi_dev_list);
 DEFINE_SPINLOCK(ncsi_dev_lock);
=20
+static void ncsi_schedule_work(struct ncsi_dev_priv *ndp)
+{
+	unsigned long flags;
+
+	spin_lock_irqsave(&ndp->lock, flags);
+	if (!(ndp->flags & NCSI_DEV_UNREGISTERED))
+		schedule_work(&ndp->work);
+	spin_unlock_irqrestore(&ndp->lock, flags);
+}
+
 bool ncsi_channel_has_link(struct ncsi_channel *channel)
 {
 	return !!(channel->modes[NCSI_MODE_LINK].data[2] & 0x1);
@@ -98,6 +108,9 @@ static void ncsi_channel_monitor(struct timer_list *t)
 	unsigned long flags;
 	int state, ret;
=20
+	if (READ_ONCE(ndp->flags) & NCSI_DEV_UNREGISTERED)
+		return;
+
 	spin_lock_irqsave(&nc->lock, flags);
 	state =3D nc->state;
 	chained =3D !list_empty(&nc->link);
@@ -159,9 +172,14 @@ bad_state:
 	}
=20
 	spin_lock_irqsave(&nc->lock, flags);
+	if (READ_ONCE(ndp->flags) & NCSI_DEV_UNREGISTERED) {
+		nc->monitor.enabled =3D false;
+		spin_unlock_irqrestore(&nc->lock, flags);
+		return;
+	}
 	nc->monitor.state++;
-	spin_unlock_irqrestore(&nc->lock, flags);
 	mod_timer(&nc->monitor.timer, jiffies + HZ);
+	spin_unlock_irqrestore(&nc->lock, flags);
 }
=20
 void ncsi_start_channel_monitor(struct ncsi_channel *nc)
@@ -169,12 +187,15 @@ void ncsi_start_channel_monitor(struct ncsi_channel *nc)
 	unsigned long flags;
=20
 	spin_lock_irqsave(&nc->lock, flags);
+	if (nc->package->ndp->flags & NCSI_DEV_UNREGISTERED) {
+		spin_unlock_irqrestore(&nc->lock, flags);
+		return;
+	}
 	WARN_ON_ONCE(nc->monitor.enabled);
 	nc->monitor.enabled =3D true;
 	nc->monitor.state =3D NCSI_CHANNEL_MONITOR_START;
-	spin_unlock_irqrestore(&nc->lock, flags);
-
 	mod_timer(&nc->monitor.timer, jiffies + HZ);
+	spin_unlock_irqrestore(&nc->lock, flags);
 }
=20
 void ncsi_stop_channel_monitor(struct ncsi_channel *nc)
@@ -182,10 +203,6 @@ void ncsi_stop_channel_monitor(struct ncsi_channel *nc)
 	unsigned long flags;
=20
 	spin_lock_irqsave(&nc->lock, flags);
-	if (!nc->monitor.enabled) {
-		spin_unlock_irqrestore(&nc->lock, flags);
-		return;
-	}
 	nc->monitor.enabled =3D false;
 	spin_unlock_irqrestore(&nc->lock, flags);
=20
@@ -409,7 +426,7 @@ void ncsi_free_request(struct ncsi_request *nr)
 	spin_unlock_irqrestore(&ndp->lock, flags);
=20
 	if (driven && cmd && --ndp->pending_req_num =3D=3D 0)
-		schedule_work(&ndp->work);
+		ncsi_schedule_work(ndp);
=20
 	/* Release command and response */
 	consume_skb(cmd);
@@ -437,6 +454,9 @@ static void ncsi_request_timeout(struct timer_list *t)
 	struct ncsi_channel *nc;
 	unsigned long flags;
=20
+	if (READ_ONCE(ndp->flags) & NCSI_DEV_UNREGISTERED)
+		return;
+
 	/* If the request already had associated response,
 	 * let the response handler to release it.
 	 */
@@ -1052,7 +1072,7 @@ static void ncsi_configure_channel(struct ncsi_dev_priv=
 *ndp)
 		}
 		if (ret < 0) {
 			nd->state =3D ncsi_dev_state_config_clear_vids;
-			schedule_work(&ndp->work);
+			ncsi_schedule_work(ndp);
 		}
=20
 		break;
@@ -1086,7 +1106,7 @@ static void ncsi_configure_channel(struct ncsi_dev_priv=
 *ndp)
 			ret =3D clear_one_vid(ndp, nc, &nca);
 			if (ret) {
 				nd->state =3D ncsi_dev_state_config_svf;
-				schedule_work(&ndp->work);
+				ncsi_schedule_work(ndp);
 				break;
 			}
 			/* Repeat */
@@ -1096,7 +1116,7 @@ static void ncsi_configure_channel(struct ncsi_dev_priv=
 *ndp)
 			ret =3D set_one_vid(ndp, nc, &nca);
 			if (ret) {
 				nd->state =3D ncsi_dev_state_config_ev;
-				schedule_work(&ndp->work);
+				ncsi_schedule_work(ndp);
 				break;
 			}
 			/* Repeat */
@@ -1243,6 +1263,10 @@ static int ncsi_choose_active_channel(struct ncsi_dev_=
priv *ndp)
 	bool with_link;
=20
 	spin_lock_irqsave(&ndp->lock, flags);
+	if (ndp->flags & NCSI_DEV_UNREGISTERED) {
+		spin_unlock_irqrestore(&ndp->lock, flags);
+		return -ENODEV;
+	}
 	hot_nc =3D ndp->hot_channel;
 	spin_unlock_irqrestore(&ndp->lock, flags);
=20
@@ -1408,15 +1432,14 @@ static void ncsi_probe_channel(struct ncsi_dev_priv *=
ndp)
 		if (!ndp->active_package) {
 			/* No response */
 			nd->state =3D ncsi_dev_state_probe_dp;
-			schedule_work(&ndp->work);
+			ncsi_schedule_work(ndp);
 			break;
 		}
 		nd->state =3D ncsi_dev_state_probe_cis;
 		if (IS_ENABLED(CONFIG_NCSI_OEM_CMD_GET_MAC) &&
 		    ndp->mlx_multi_host)
 			nd->state =3D ncsi_dev_state_probe_mlx_gma;
-
-		schedule_work(&ndp->work);
+		ncsi_schedule_work(ndp);
 		break;
 	case ncsi_dev_state_probe_mlx_gma:
 		ndp->pending_req_num =3D 1;
@@ -1537,6 +1560,9 @@ static void ncsi_dev_work(struct work_struct *work)
 			struct ncsi_dev_priv, work);
 	struct ncsi_dev *nd =3D &ndp->ndev;
=20
+	if (READ_ONCE(ndp->flags) & NCSI_DEV_UNREGISTERED)
+		return;
+
 	switch (nd->state & ncsi_dev_state_major) {
 	case ncsi_dev_state_probe:
 		ncsi_probe_channel(ndp);
@@ -1772,8 +1798,11 @@ struct ncsi_dev *ncsi_register_dev(struct net_device *=
dev,
 		return NULL;
=20
 	nd =3D &ndp->ndev;
+	kref_init(&ndp->ref);
+	init_completion(&ndp->refs_zero);
 	nd->state =3D ncsi_dev_state_registered;
 	nd->dev =3D dev;
+	dev_hold(dev);
 	nd->handler =3D handler;
 	ndp->pending_req_num =3D 0;
 	INIT_LIST_HEAD(&ndp->channel_queue);
@@ -1818,6 +1847,9 @@ int ncsi_start_dev(struct ncsi_dev *nd)
 {
 	struct ncsi_dev_priv *ndp =3D TO_NCSI_DEV_PRIV(nd);
=20
+	if (READ_ONCE(ndp->flags) & NCSI_DEV_UNREGISTERED)
+		return -ENODEV;
+
 	if (nd->state !=3D ncsi_dev_state_registered &&
 	    nd->state !=3D ncsi_dev_state_functional)
 		return -ENOTTY;
@@ -1826,7 +1858,7 @@ int ncsi_start_dev(struct ncsi_dev *nd)
 		ndp->package_probe_id =3D 0;
 		ndp->channel_probe_id =3D 0;
 		nd->state =3D ncsi_dev_state_probe;
-		schedule_work(&ndp->work);
+		ncsi_schedule_work(ndp);
 		return 0;
 	}
=20
@@ -1875,6 +1907,10 @@ int ncsi_reset_dev(struct ncsi_dev *nd)
=20
 	spin_lock_irqsave(&ndp->lock, flags);
=20
+	if (ndp->flags & NCSI_DEV_UNREGISTERED) {
+		spin_unlock_irqrestore(&ndp->lock, flags);
+		return -ENODEV;
+	}
 	if (!(ndp->flags & NCSI_DEV_RESET)) {
 		/* Haven't been called yet, check states */
 		switch (nd->state & ncsi_dev_state_major) {
@@ -1936,39 +1972,81 @@ int ncsi_reset_dev(struct ncsi_dev *nd)
 	if (!active) {
 		/* Done */
 		spin_lock_irqsave(&ndp->lock, flags);
+		if (ndp->flags & NCSI_DEV_UNREGISTERED) {
+			spin_unlock_irqrestore(&ndp->lock, flags);
+			return -ENODEV;
+		}
 		ndp->flags &=3D ~NCSI_DEV_RESET;
 		spin_unlock_irqrestore(&ndp->lock, flags);
 		return ncsi_choose_active_channel(ndp);
 	}
=20
 	spin_lock_irqsave(&ndp->lock, flags);
+	if (ndp->flags & NCSI_DEV_UNREGISTERED) {
+		spin_unlock_irqrestore(&ndp->lock, flags);
+		return -ENODEV;
+	}
 	ndp->flags |=3D NCSI_DEV_RESET;
 	ndp->active_channel =3D active;
 	ndp->active_package =3D active->package;
 	spin_unlock_irqrestore(&ndp->lock, flags);
=20
 	nd->state =3D ncsi_dev_state_suspend;
-	schedule_work(&ndp->work);
+	ncsi_schedule_work(ndp);
 	return 0;
 }
=20
+static void ncsi_dev_priv_release(struct kref *ref)
+{
+	struct ncsi_dev_priv *ndp =3D container_of(ref, struct ncsi_dev_priv, ref);
+
+	complete(&ndp->refs_zero);
+}
+
+void ncsi_dev_priv_put(struct ncsi_dev_priv *ndp)
+{
+	dev_put(ndp->ndev.dev);
+	kref_put(&ndp->ref, ncsi_dev_priv_release);
+}
+
 void ncsi_unregister_dev(struct ncsi_dev *nd)
 {
 	struct ncsi_dev_priv *ndp =3D TO_NCSI_DEV_PRIV(nd);
+	struct ncsi_channel *nc;
 	struct ncsi_package *np, *tmp;
+	struct ncsi_request *nr;
 	unsigned long flags;
+	int i;
=20
 	dev_remove_pack(&ndp->ptype);
-
-	list_for_each_entry_safe(np, tmp, &ndp->packages, node)
-		ncsi_remove_package(np);
+	spin_lock_irqsave(&ndp->lock, flags);
+	ndp->flags |=3D NCSI_DEV_UNREGISTERED;
+	spin_unlock_irqrestore(&ndp->lock, flags);
=20
 	spin_lock_irqsave(&ncsi_dev_lock, flags);
 	list_del_rcu(&ndp->node);
 	spin_unlock_irqrestore(&ncsi_dev_lock, flags);
+	synchronize_rcu();
=20
 	disable_work_sync(&ndp->work);
=20
+	list_for_each_entry(np, &ndp->packages, node)
+		list_for_each_entry(nc, &np->channels, node)
+			ncsi_stop_channel_monitor(nc);
+
+	for (i =3D 0; i < ARRAY_SIZE(ndp->requests); i++) {
+		nr =3D &ndp->requests[i];
+		timer_delete_sync(&nr->timer);
+		spin_lock_irqsave(&ndp->lock, flags);
+		nr->enabled =3D false;
+		spin_unlock_irqrestore(&ndp->lock, flags);
+	}
+
+	ncsi_dev_priv_put(ndp);
+	wait_for_completion(&ndp->refs_zero);
+
+	list_for_each_entry_safe(np, tmp, &ndp->packages, node)
+		ncsi_remove_package(np);
 	kfree(ndp);
 }
 EXPORT_SYMBOL_GPL(ncsi_unregister_dev);
diff --git a/net/ncsi/ncsi-netlink.c b/net/ncsi/ncsi-netlink.c
index 8cc5383..2739257 100644
--- a/net/ncsi/ncsi-netlink.c
+++ b/net/ncsi/ncsi-netlink.c
@@ -47,10 +47,15 @@ static struct ncsi_dev_priv *ndp_from_ifindex(struct net =
*net, u32 ifindex)
 		return NULL;
 	}
=20
+	rcu_read_lock();
 	nd =3D ncsi_find_dev(dev);
 	ndp =3D nd ? TO_NCSI_DEV_PRIV(nd) : NULL;
+	if (ndp && !kref_get_unless_zero(&ndp->ref))
+		ndp =3D NULL;
+	rcu_read_unlock();
=20
-	dev_put(dev);
+	if (!ndp)
+		dev_put(dev);
 	return ndp;
 }
=20
@@ -175,38 +180,42 @@ static int ncsi_pkg_info_nl(struct sk_buff *msg, struct=
 genl_info *info)
 		return -ENODEV;
=20
 	skb =3D genlmsg_new(NLMSG_DEFAULT_SIZE, GFP_KERNEL);
-	if (!skb)
-		return -ENOMEM;
+	if (!skb) {
+		rc =3D -ENOMEM;
+		goto put_ndp;
+	}
=20
 	hdr =3D genlmsg_put(skb, info->snd_portid, info->snd_seq,
 			  &ncsi_genl_family, 0, NCSI_CMD_PKG_INFO);
-	if (!hdr) {
-		kfree_skb(skb);
-		return -EMSGSIZE;
-	}
+	if (!hdr)
+		goto err_msg;
=20
 	package_id =3D nla_get_u32(info->attrs[NCSI_ATTR_PACKAGE_ID]);
=20
 	attr =3D nla_nest_start_noflag(skb, NCSI_ATTR_PACKAGE_LIST);
-	if (!attr) {
-		kfree_skb(skb);
-		return -EMSGSIZE;
-	}
-	rc =3D ncsi_write_package_info(skb, ndp, package_id);
+	if (!attr)
+		goto err_msg;
=20
+	rc =3D ncsi_write_package_info(skb, ndp, package_id);
 	if (rc) {
 		nla_nest_cancel(skb, attr);
-		goto err;
+		goto out_free;
 	}
=20
 	nla_nest_end(skb, attr);
=20
 	genlmsg_end(skb, hdr);
-	return genlmsg_reply(skb, info);
+	rc =3D genlmsg_reply(skb, info);
=20
-err:
-	kfree_skb(skb);
+put_ndp:
+	ncsi_dev_priv_put(ndp);
 	return rc;
+
+err_msg:
+	rc =3D -EMSGSIZE;
+out_free:
+	kfree_skb(skb);
+	goto put_ndp;
 }
=20
 static int ncsi_pkg_info_all_nl(struct sk_buff *skb,
@@ -240,21 +249,18 @@ static int ncsi_pkg_info_all_nl(struct sk_buff *skb,
 		if (np->id =3D=3D package_id)
 			package =3D np;
=20
-	if (!package)
-		return 0; /* done */
-
+	if (!package) {
+		rc =3D 0;
+		goto put_ndp;
+	}
 	hdr =3D genlmsg_put(skb, NETLINK_CB(cb->skb).portid, cb->nlh->nlmsg_seq,
 			  &ncsi_genl_family, NLM_F_MULTI,  NCSI_CMD_PKG_INFO);
-	if (!hdr) {
-		rc =3D -EMSGSIZE;
-		goto err;
-	}
+	if (!hdr)
+		goto err_msg;
=20
 	attr =3D nla_nest_start_noflag(skb, NCSI_ATTR_PACKAGE_LIST);
-	if (!attr) {
-		rc =3D -EMSGSIZE;
-		goto err;
-	}
+	if (!attr)
+		goto err_msg;
 	rc =3D ncsi_write_package_info(skb, ndp, package->id);
 	if (rc) {
 		nla_nest_cancel(skb, attr);
@@ -265,10 +271,15 @@ static int ncsi_pkg_info_all_nl(struct sk_buff *skb,
 	genlmsg_end(skb, hdr);
=20
 	cb->args[0] =3D package_id + 1;
+	rc =3D skb->len;
+	goto put_ndp;
=20
-	return skb->len;
+err_msg:
+	rc =3D -EMSGSIZE;
 err:
 	genlmsg_cancel(skb, hdr);
+put_ndp:
+	ncsi_dev_priv_put(ndp);
 	return rc;
 }
=20
@@ -279,6 +290,7 @@ static int ncsi_set_interface_nl(struct sk_buff *msg, str=
uct genl_info *info)
 	u32 package_id, channel_id;
 	struct ncsi_dev_priv *ndp;
 	unsigned long flags;
+	int rc;
=20
 	if (!info || !info->attrs)
 		return -EINVAL;
@@ -302,7 +314,7 @@ static int ncsi_set_interface_nl(struct sk_buff *msg, str=
uct genl_info *info)
 			package =3D np;
 	if (!package) {
 		/* The user has set a package that does not exist */
-		return -ERANGE;
+		goto err_range;
 	}
=20
 	channel =3D NULL;
@@ -317,7 +329,7 @@ static int ncsi_set_interface_nl(struct sk_buff *msg, str=
uct genl_info *info)
 			netdev_info(ndp->ndev.dev,
 				    "NCSI: Channel %u does not exist!\n",
 				    channel_id);
-			return -ERANGE;
+			goto err_range;
 		}
 	}
=20
@@ -350,7 +362,15 @@ static int ncsi_set_interface_nl(struct sk_buff *msg, st=
ruct genl_info *info)
 	if (!(ndp->flags & NCSI_DEV_RESET))
 		ncsi_reset_dev(&ndp->ndev);
=20
-	return 0;
+	rc =3D 0;
+	goto put_ndp;
+
+err_range:
+	rc =3D -ERANGE;
+
+put_ndp:
+	ncsi_dev_priv_put(ndp);
+	return rc;
 }
=20
 static int ncsi_clear_interface_nl(struct sk_buff *msg, struct genl_info *in=
fo)
@@ -389,6 +409,7 @@ static int ncsi_clear_interface_nl(struct sk_buff *msg, s=
truct genl_info *info)
 	if (!(ndp->flags & NCSI_DEV_RESET))
 		ncsi_reset_dev(&ndp->ndev);
=20
+	ncsi_dev_priv_put(ndp);
 	return 0;
 }
=20
@@ -433,6 +454,10 @@ static int ncsi_send_cmd_nl(struct sk_buff *msg, struct =
genl_info *info)
 		ret =3D -ENODEV;
 		goto out;
 	}
+	if (READ_ONCE(ndp->flags) & NCSI_DEV_UNREGISTERED) {
+		ret =3D -ENODEV;
+		goto out_netlink;
+	}
=20
 	package_id =3D nla_get_u32(info->attrs[NCSI_ATTR_PACKAGE_ID]);
 	channel_id =3D nla_get_u32(info->attrs[NCSI_ATTR_CHANNEL_ID]);
@@ -479,6 +504,7 @@ out_netlink:
 				      info->nlhdr,
 				      ret);
 	}
+	ncsi_dev_priv_put(ndp);
 out:
 	return ret;
 }
@@ -639,6 +665,7 @@ static int ncsi_set_package_mask_nl(struct sk_buff *msg,
 			ncsi_reset_dev(&ndp->ndev);
 	}
=20
+	ncsi_dev_priv_put(ndp);
 	return rc;
 }
=20
@@ -650,6 +677,7 @@ static int ncsi_set_channel_mask_nl(struct sk_buff *msg,
 	u32 package_id, channel_id;
 	struct ncsi_dev_priv *ndp;
 	unsigned long flags;
+	int rc;
=20
 	if (!info || !info->attrs)
 		return -EINVAL;
@@ -675,9 +703,9 @@ static int ncsi_set_channel_mask_nl(struct sk_buff *msg,
 			package =3D np;
 			break;
 		}
-	if (!package)
-		return -ERANGE;
-
+	if (!package) {
+		goto err_range;
+	}
 	spin_lock_irqsave(&package->lock, flags);
=20
 	channel =3D NULL;
@@ -690,7 +718,7 @@ static int ncsi_set_channel_mask_nl(struct sk_buff *msg,
 			}
 		if (!channel) {
 			spin_unlock_irqrestore(&package->lock, flags);
-			return -ERANGE;
+			goto err_range;
 		}
 		netdev_dbg(ndp->ndev.dev,
 			   "NCSI: Channel %u set as preferred channel\n",
@@ -721,7 +749,15 @@ static int ncsi_set_channel_mask_nl(struct sk_buff *msg,
 	if (!(ndp->flags & NCSI_DEV_RESET))
 		ncsi_reset_dev(&ndp->ndev);
=20
-	return 0;
+	rc =3D 0;
+	goto put_ndp;
+
+err_range:
+	rc =3D -ERANGE;
+
+put_ndp:
+	ncsi_dev_priv_put(ndp);
+	return rc;
 }
=20
 static const struct genl_small_ops ncsi_ops[] =3D {
