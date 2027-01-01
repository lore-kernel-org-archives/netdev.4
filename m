Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798797292;
	b=vLr4RC8G7HV/91vKAVfh90e+3RPQsnA00Ihr4JdyL5RKjCoGWAn+Vdj/s4/oa63MPKFW
	 +NmW2C6fM3i+Dhjy9GDDihmJHpl020blHRzKIIsmDWHL31mPggaq1+5DIIaaZbifzvVSR
	 kGp4rG47ygaY4h/6IqN0BLpJAIxwEh8ilm3g0wYA56apDRjVuFK129/x6gdDYwytKPneB
	 xY3JUz/UsTqh4tNelyL3Uox3I58Vt11h5zhE2KY+HJZwJO1Ap2havYw0BYazsOkWd7jTC
	 DwHYVoFrai0xBOkZuZZBr8v6h/jwuJXdLH75NhkHJIrglRrFKcGslK6dycw2ByT3Pgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798797292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EWH5JyxtsRslXOTfipYLhWJ9RDxPOQnrBmI64sKhYZA=;
	b=mnRTAf5aGwOBa86KX78u7OjyIaEvfGTtY2AZLfvxaCpMVNW7SReQxWFtgz+g4IHmHi5f
	 /kL0kx/dp+6j8UHz7vyzAz+Ad+J2M0ezM4NcMUNMrAgppI+ficP316TUc7e2/Zo/skI7M
	 YcOy2+vtafO2Td5rpSTu4WNigMi1AjzzrCCBKuAyjkWzyFOP5plWQxJnhvGdE/5Xzeajs
	 odAQAPYPaDCx1xsXZmukdOpOHpZomqKWKjTLeqcuTTVierYHVzDAi8q7TeGUwoC47Conc
	 j1czgFFfd3hfZAdgc6yBNA/BPtTZ22Z7Bwu7nBycsf3Pom9sLxQQXN4h0FMRhsCm6JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=APVObicp;
	arc=none smtp.remote-ip=209.85.221.170
Received: from mail-vk1-f170.google.com (mail-vk1-f170.google.com [209.85.221.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 708BC606A683
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 09:54:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 708BC606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=APVObicp
Received: by mail-vk1-f170.google.com with SMTP id 71dfb90a1353d-5f1da282e4cso6200463e0c.0
        for <netdev@vger.kernel.org>; Fri, 01 Jan 2027 01:54:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798797290; x=1799402090; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EWH5JyxtsRslXOTfipYLhWJ9RDxPOQnrBmI64sKhYZA=;
        b=APVObicpj4L8BrqdSnmmP+3wjELjk76NxasIhO0DrGZ3Jhfpiq1PpfMVwmMQN7+eji
         ftMeR4sly1Qi/thJcblIxskw6cFJ2sby4+g5yj3FInUdwNPXosXGzvaFXZGnpGLQk1uA
         a4XwqcXzSbIeFrrfX/iZ9EV6t4LRS02IhZP4KRJchj++bQZQVzSCqlRCTd81Ef/5mGUF
         9vOLYyfOVRDJ1IMXjfOnZmoeiIK6Z02p0ATZOQdDWC+7WVD/lrpbAiFy6ch8UayJJPlk
         o1rhrzcgR0oB0DDjavnFW/cM9Ka+twypITIVJwX9HJY3DFf673c+s9Jnzka7znNOW8kO
         riNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798797290; x=1799402090;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EWH5JyxtsRslXOTfipYLhWJ9RDxPOQnrBmI64sKhYZA=;
        b=ChfC7WJ4cl2DG9tf5SfzBw7JZcVjIKxulr+W4kNIBJsrJMtg1BBAdrncvquQZ/4Ncl
         MRQPAwUNvixoZlNGSII2HiDZc5fT03Ziw0QpomgWhiYEXagIBhp/d1IUMUYd7n6FVNHa
         2nMWiN5JMQ+gs6tQ1x6nOmvBGT+KuWah2pbjMi73ie2GkushMBpeJ2RPfsmVnSgHsrUI
         liRUmnoXCo20cbAJUYP7kJJQ6/3oDHKvts5ApISszH2Fg6SJWQT7gwKZ+pNykHeWCg1D
         RNy3M0RNmG4yksU0glHCnDoNCLzyyXkE+4HqkXumQsSygBatGIdPJlFTEUbrnPTNSPlJ
         tIBA==
X-Gm-Message-State: AB4q+uGC/PYOQMWRUGUiEDPkewzvQp9+f1TbaM3FYGgfe8FFj7jTNj1M
	fRY29kIFyahpQ88YQToYxQqy1Po6AWEpOyIn6oUVrWV54EuguYUaJAl97h3Sh3cY
X-Gm-Gg: AZFdTZfPwmHUIcyIiMX0YcBbQjAz+mVsmGEDRVpz/ijOUs0eD9+DPQw9uT5e4c6cGyU
	RpkaYdUrcmzDtW0gM92/nv38cbnfmQKsFSvt+6pQ3oPjiggV5Aig4PEpGUpAVDz1CHqjmZ/bA3Q
	e5RwkJtvi8JkIl8YKamGuvxv9VUaUIBHMbYUutFsTzO+2iyFJG3k9aF9P2jfxdHMOVYPPLJhElY
	yJDa4ajv/gF1LyBdeSRTyGJdQbUSFJbMQXn5c9T6wwXwTazVEmpQQBfek5iDYX1IEBdJ/iq6j/I
	3qaaAkvKR4XmB0K6r3id8fBlPS5uxyZA6kU6st1ZFV4yj8N0HKTVy3VdxFdCDQ9QrQjvkGe6ogP
	vwi7si3MlX+C0+dzMzslzdAiU8B/PRUGBVuoKjn/+AVxqgiDFf9GT8pH2ilYG9UA/omhEx2Yw5V
	x/yLpa+A72XaCvjDfHFZYVxvfhLxUe7At5JOHnXlSbFjqKZDlLtH/xODhRXQP+tYYdDeLz9oMe/
	3XlxsSl3tOPqIfFNI0Ojz8z9Pxza6s5hkxnpwObh339JTnLVisdieXyC300XiDTDgGzjdYRSS5z
	dkgRh4BpAK+dHTRYrV7mhD+xXhM9JpGKwFHz08CeOWbHbYvcLEu1ajkWBzWbLrgTfLFzp+G2TH+
	fxLcNoQ==
X-Received: by 2002:a05:6122:78a:b0:5f0:34b0:a7b7 with SMTP id 71dfb90a1353d-5f1f2395836mr7316463e0c.1.1798797290344;
        Fri, 01 Jan 2027 01:54:50 -0800 (PST)
Received: from houminxi ([61.170.226.198])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d8f50fe5sm10268882e0c.2.2027.01.01.01.54.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 01:54:49 -0800 (PST)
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
Subject: [PATCH net v10 3/3] net: openvswitch: annotate lockless user feature readers
Date: Fri,  1 Jan 2027 04:53:45 -0500
Message-ID: <c56e550f7dff68dd9c08433f32dba1e9c87d14db.1798727565.git.houminxi@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1798727565.git.houminxi@gmail.com>
References: <cover.1798727565.git.houminxi@gmail.com>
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
index 41b69d88feb4..d1fc2e6b8fdb 100644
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
