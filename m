Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798095211;
	b=Ybwqau1lpv8H5DNXUtbNPDYbkIe7wOZMq6jZwqo53dnYBUg3GxBriXwvudCCzm2RO7NW
	 4W/QTprhn7h0OyRXI3YXgawuKUcOvRPeqQcfXq7ddb3fAV5WFbS83nba0z6+dRE+rpsV+
	 xvmGYCSf21OCi0xZ/1zOaGOo0L8dIsCUEvzs4ERCg8Dal+XGVapeMsjPpITzZXrrMoSDl
	 lYYnNqIFC2vMbIrBSG7yL+r0cPeTPse3M+JeAva+Dyx1sNC9lQlEQh9XK4NmONa8+YxZe
	 qA/suYSiGPL5UFH/+buYYVm/rxWRB0+PkE8ekFzk7g8kC6+tl9JJlkZjBXuZVs159jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798095211;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DGqfyXSRh2bOVZGmBWmSIK15j6aSytj33T/7Yfe2kqY=;
	b=hbvEDTIh+mhs2BkBbhcOQbGAm1aczQu1/1M8xIT1ykgr6elU0buSbsWyqHxuPfD5e2o1
	 4cubjQd/14PIoTw4VWVtnuX0BJXpYrf3Qn/JYSHGc8qpQ3l5/DnVfX/4miUdcmlkgTmdg
	 a9wriDXHU6EIJ9hnXchr+mVeJBkUZIVx1U+ksWheeA6+vC7jb0N1Rju+eiiYW1XN3el/q
	 ldPi/aoI+oYsxko15DkdIE63+0uOG08mAUw3UXCgrLoS/AyEee1q93ybr0FCusdvPE9+f
	 JoG+fhhljyM0SefMB9ewYmu0r9UnImepOx5p1ShfNmjXnhMpz0HBTuGJZqVQ689Mrfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YOYwGBKV;
	arc=none smtp.remote-ip=209.85.217.43
Received: from mail-vs1-f43.google.com (mail-vs1-f43.google.com [209.85.217.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09BD4606A681
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 06:53:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09BD4606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YOYwGBKV
Received: by mail-vs1-f43.google.com with SMTP id ada2fe7eead31-7d2eba2b74aso1408531137.2
        for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 22:53:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798095210; x=1798700010; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DGqfyXSRh2bOVZGmBWmSIK15j6aSytj33T/7Yfe2kqY=;
        b=YOYwGBKV2q2E4SUEvWuNjgQdfCAlWSARtFBJbMfHJBJIa7LTlv1S5aIKvLnWMJp7Jx
         kQLe6+F9+TbyHOXbXaSCwNX0dItfc9lMbjeauqNHfocpJBdw7zY7j3jn0dNIKuQ6HHJz
         WLfcMsFtvYfu0Noi5SlDzCFp1qtltPh/4l7t+WGNBYulukzxUjzzSlZXPe7mduFvWfuy
         b+qEMtcEmoSTbTUIdBcmkspWiOGaLRPdz5+WXprwY2zkOGhPPU200qW0vkCGxvO/Oqah
         0lzEhkWhV93HOnsMX3ylcZoTgEW2qWcXaYtaIVW/Hd2QDJelC1J2nFX5p56ucQsJNOL6
         GMlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798095210; x=1798700010;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DGqfyXSRh2bOVZGmBWmSIK15j6aSytj33T/7Yfe2kqY=;
        b=y9H3lR0GAAbtcto1X++ewna9XqIuFkujSwExKIAoQrHUO426TBmc4r7rGoPLuTNuL5
         zDdESwGUl5EYfHDEQbvz1yNCDRD/rIlctC26BI//e+LHnRgTyMuncyuX79f/Ku5UZB2Y
         5zGG/VgnkWvfDlqugxf+yjugwM6rVwfYS9qMQT3SZiX/TQxQC7sNr+b+G+ZJoTACH+a4
         0lOP3mwwTL4x693Lo6r4VoSg/9ynnwwGiX5l40U2Y8WHiF1JbBKeMzC9NlE8EgOXum5G
         hA9K+WC/FGn0+QWjm1xjaZ5+piu5hdepyq7G/2mU9JG9QHBIsjobw36rmBUv4c382q1g
         XCiA==
X-Gm-Message-State: AB4q+uF2jEFaJ95jWFvs80y3wP0xnRZnHKdbZ514L1s01NJY1knCbZ8z
	50LLifsCHFrVSuFxbYo0brSVs9gDNI0yVoKNLcOlJ1akY4YmZDLYqcMDzmUo8nzR
X-Gm-Gg: AZFdTZeDhlkEDdczwi+/Vemp/gYlZCgtqBz1jI/s01Xr48OgUuAgRsMQn1g1V55MYd6
	CLQQ297Ic+R+4xUBlrN1SSrZd8Zi6Dzr8PDgRQTcSs9L47gaLWL6t4bmFw2RQ56M05P5hk+lyWR
	1wPw0h4cy9xxIqCoZYq0va5K/AAQb6s/7KNYel8cVnUQa8rWpg0fPgrFNhnZW3pgMaPZrYmjeSv
	/nwYRYqI9YIeV1foNa2IQf1u8b6Z4vqURhorr9ygrs3k9XMUUHo8Eo6s7ZOBHrrZ4255C7T1/zf
	jdNdO2xMX/2BIcmemfR0aLZiu5c4p1NQaFgoMq6jkRTOY3QA/eo92dXSsXuxP4R8Bu1UewRc2yr
	radUIH6x5TqeDo+Lr4TwtS2VS5YkOyjR5CS/nY4isrf/MPpFRSMsotGv5cX4hDwoXQA655WIg+P
	Lpzh/vwKkBUuVeO4XmueN4lU7GQB/e3oya5YVsXjwh4M28TBpSJUHtEJOhQTsM6tFC+2PPlxO6y
	eiHOOfhOU/+Gt7oO3pgslqID/dMF322kG39SGVSscb056JdXqjwkH6FwlkUBgLgDTa8yfBUOIIH
	XFMmGaxirkS/K1JzOx4Tx39kXViPenE2/UMoWBWHmOM2RK91XVe4N6+dWVQdgOP5QTbWoTUzaWW
	DBXa92A==
X-Received: by 2002:a05:6102:914:b0:7dd:77d7:b14c with SMTP id ada2fe7eead31-7ddc005bd26mr3062816137.32.1798095209929;
        Wed, 23 Dec 2026 22:53:29 -0800 (PST)
Received: from houminxi ([61.170.225.237])
        by smtp.googlemail.com with ESMTPSA id ada2fe7eead31-7dd9087b5cesm4765236137.3.2026.12.23.22.53.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 22:53:28 -0800 (PST)
From: Minxi Hou <houminxi@gmail.com>
To: netdev@vger.kernel.org
Cc: aconole@ovn.org,
	davem@davemloft.net,
	dev@openvswitch.org,
	echaudron@ovn.org,
	edumazet@kernel.org,
	horms@kernel.org,
	i.maximets@ovn.org,
	i.maximets@redhat.com,
	jesse@nicira.com,
	jhs@mojatatu.com,
	kuba@kernel.org,
	linux-kselftest@vger.kernel.org,
	matttbe@kernel.org,
	pabeni@redhat.com,
	paulb@nvidia.com,
	shuah@kernel.org,
	stable@vger.kernel.org,
	tgraf@suug.ch,
	willemb@google.com,
	zoltan.kiss@citrix.com
Subject: [PATCH net v9 3/4] net: openvswitch: annotate lockless user feature readers
Date: Thu, 24 Dec 2026 01:52:45 -0500
Message-ID: <20261224065246.3615325-4-houminxi@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224065246.3615325-1-houminxi@gmail.com>
References: <20261224065246.3615325-1-houminxi@gmail.com>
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

Three packet and RCU paths still read dp->user_features without holding
ovs_mutex. Use READ_ONCE() for those lockless reads and keep ordinary
loads where ovs_mutex is already held.

Document the locking rule on user_features and note that the recirc
sharing bit tracks this datapath's reference to the global tc skb
extension key.

Signed-off-by: Minxi Hou <houminxi@gmail.com>
---
 net/openvswitch/actions.c  | 2 +-
 net/openvswitch/datapath.c | 3 ++-
 net/openvswitch/datapath.h | 6 +++++-
 net/openvswitch/vport.c    | 2 +-
 4 files changed, 9 insertions(+), 4 deletions(-)

diff --git a/net/openvswitch/actions.c b/net/openvswitch/actions.c
index c8503901c953..bf8e61488933 100644
--- a/net/openvswitch/actions.c
+++ b/net/openvswitch/actions.c
@@ -915,7 +915,7 @@ static int output_userspace(struct datapath *dp, struct sk_buff *skb,
 		case OVS_USERSPACE_ATTR_PID:
 			if (OVS_CB(skb)->upcall_pid)
 				upcall.portid = OVS_CB(skb)->upcall_pid;
-			else if (dp->user_features &
+			else if (READ_ONCE(dp->user_features) &
 				 OVS_DP_F_DISPATCH_UPCALL_PER_CPU)
 				upcall.portid =
 				  ovs_dp_get_upcall_portid(dp,
diff --git a/net/openvswitch/datapath.c b/net/openvswitch/datapath.c
index 67bc2b0be82f..579a707bc11b 100644
--- a/net/openvswitch/datapath.c
+++ b/net/openvswitch/datapath.c
@@ -269,7 +269,8 @@ void ovs_dp_process_packet(struct sk_buff *skb, struct sw_flow_key *key)
 
 		if (OVS_CB(skb)->upcall_pid)
 			upcall.portid = OVS_CB(skb)->upcall_pid;
-		else if (dp->user_features & OVS_DP_F_DISPATCH_UPCALL_PER_CPU)
+		else if (READ_ONCE(dp->user_features) &
+			 OVS_DP_F_DISPATCH_UPCALL_PER_CPU)
 			upcall.portid =
 			    ovs_dp_get_upcall_portid(dp, smp_processor_id());
 		else
diff --git a/net/openvswitch/datapath.h b/net/openvswitch/datapath.h
index 7a7afaeceee5..beae706212ab 100644
--- a/net/openvswitch/datapath.h
+++ b/net/openvswitch/datapath.h
@@ -76,7 +76,11 @@ struct dp_nlsk_pids {
  * ovs_mutex and RCU.
  * @stats_percpu: Per-CPU datapath statistics.
  * @net: Reference to net namespace.
- * @user_features: Bitmap of enabled %OVS_DP_F_* features.
+ * @user_features: Bitmap of enabled %OVS_DP_F_* features. Written by
+ * ovs_dp_set_user_features() under ovs_mutex. Readers holding ovs_mutex use
+ * ordinary loads; lockless readers use READ_ONCE(). The
+ * %OVS_DP_F_TC_RECIRC_SHARING bit tracks this datapath's tc skb extension
+ * reference.
  * @max_headroom: The maximum headroom of all vports in this datapath; it will
  * be used by all the internal vports in this dp.
  * @meter_tbl: Meter table.
diff --git a/net/openvswitch/vport.c b/net/openvswitch/vport.c
index 04e4df103b26..8e454f191425 100644
--- a/net/openvswitch/vport.c
+++ b/net/openvswitch/vport.c
@@ -375,7 +375,7 @@ int ovs_vport_get_upcall_portids(const struct vport *vport,
 
 	ids = rcu_dereference_ovsl(vport->upcall_portids);
 
-	if (vport->dp->user_features & OVS_DP_F_VPORT_PIDS)
+	if (READ_ONCE(vport->dp->user_features) & OVS_DP_F_VPORT_PIDS)
 		return nla_put(skb, OVS_VPORT_ATTR_UPCALL_PID,
 			       ids->n_ids * sizeof(u32), (void *)ids->ids);
 	else
-- 
2.56.1

