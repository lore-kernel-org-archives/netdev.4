Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514880;
	b=VoOt41I1b+1GxbP/3GBahBp6m+CQ2UDd0LmeO98EA9HsLs/qQcsW403KPDJgbPhcFZks
	 8mraJs81EcSVre55idtF8vVpMXOZJaJPTIkt9/iid+Ny60YSIjEzQhR10Oh+tr7EgF7aD
	 j6FYM8Ig/9FNdYRiNvTXcB9KVHbYO82SswiQ2dEO1m9OEv7bEU3ty4VZWrD6YDEn6c3JZ
	 FEas9Cy1XJi8U1HbYmWUrhcYdPtXXzXa9VEGmJJWnKXsi3APatBmWvQPjSwTRqs3KWVOC
	 AU6hp+neqUMGnCf8JqX8lbakXRwT07yL1S2ywpiZ7Ucebmjm7SwEtu2ATJfQGOFQJKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514880;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=A1p6RKgBcq/wIl3EbtDtNTol4HXI0BnQv6B975ubHok=;
	b=5OLeWsRtTCWMS96+7kmr43AgHPKEaakVZm1NfrQuo9UraHVm3heR9qGQ6WyURFjEBjt6
	 ZOZIyZPJbC5lWgWk6pRN01SWZH7q5CR2vcpCzACKpcIU7Zk+u2I0Tgdhx4wlCJmbyOZaq
	 8XvA/wIIGI54sMlYloRZj7W1ymIBejGAy6ULRCkelUUfnJrG5gomEJEGnKGksgD3BEYxF
	 KTEaR+BGY4WpRFvsAgo/3t0p/SPrEgPZWH+p42fCEZ0DYdqohK0X1SmTarXShu6rffT4+
	 43MdyxWJbDkGWEXBuRVIstKQhBrL3X2Yoap/V0rP+5NqwDVlfyQYZQGfrDndPjprWjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=aefII3Hp;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F195A606A331
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 13:41:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F195A606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=aefII3Hp
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso489109f8f.2
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 05:41:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797514878; x=1798119678; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A1p6RKgBcq/wIl3EbtDtNTol4HXI0BnQv6B975ubHok=;
        b=aefII3HpiNDnHxtV+pOvNToOzlT0a4gZJnde12b7GjgFQbtIY9Q9da24jaDj9UZwgx
         OytOJZTlLYk5SmYQ6i25fzSPeWUZcZDJ7ypI8qD6wUhrGPIrK3FbJ7xAagpPnQzuu2ih
         Whv9xu/9YAbD+ekpyN4M0Ci/zKDpuomrQLokmZEr/dPhxmJn4GRvQDtYTI8d6NHNfccf
         j/DiTz/93fAmkK71Bu6xgRhMeDASY3FrJzRTERuIU7kAnB97HjleOQQlE5RH7FNE5Onr
         jVSzqiMAvzcTq+Cu6l9mMgLi1Zf3VKyObtaXBpgel0I9j4AomxqN850h/e31RKGtSEyt
         oNXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514878; x=1798119678;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A1p6RKgBcq/wIl3EbtDtNTol4HXI0BnQv6B975ubHok=;
        b=kHz65wWnEcOvcxzYeLebhmuFk/vK8WxVUJZr0+9dQyAxG0NEIzq996vkjy80ZhuIiS
         RDt4Un9aYP3GaEbMuY8hXpz9RPFjQ6Ap8nAA4Tge6dEoobqdNAANPQoTImFzIV79L2uB
         Jqqo4GCBuEm8K0kcZd7Kda8vkfS891aQyAcUCWDBERLnQ28q6CSHCY7FXvkudwrgvhx8
         8txkYQA8L7iafdL4T/IrI/ONYUjTZQbka5BYYU73ZCDKJqiguOJcNtTvf8hcMOnwX4cd
         aYqxobUgPSIzl2heOFK+QauinfwNqyGz9DHKp1SdpgFq8znFof5lYhMXGsiPFfOZJRbL
         AG3g==
X-Forwarded-Encrypted: i=1; AL+hErHhMGDiM3GwEazSrXSMzO2w/Nrf5ZX8uXBu3xhrysVKo1d0i0nOKcXtco5oe+nz9Yea7o/1lqU=@vger.kernel.org
X-Gm-Message-State: AB4q+uE08GnPw9XbXeHKEMD92feyM+XSpytzHNYbY6CNGlSGdxhAlFQj
	eHVqMOCdbMqxl7VCvvBcFpCgad7JvGzmrLdZPK5xC1kbmJIIL3eG/cmY9uzB7Z7kx64=
X-Gm-Gg: AZFdTZcF/H6y6AD/AK6bBZSWGpox4NZMOTvbvZwZ04siIIu+CiZ2q5dW95VqqUeCKMH
	F2nT29GxMqhm5ZVDH2e73aO3BKd1B8D+txqp5mOfjWOhMCnZEcmMBXQv7JRW7jyGVZgYnHnEwFk
	3DbahJgzk98SMZtP1RgEKD9+gcJ5UDa+kctkQJ1EyTgLyg9Ax/pl6r7oMFj83nwE2mGIVvYBLNN
	Hvv2dSos5PqQW/6/M12hKliT67GpW48iC67GH7ZY+mRssegvZz/7fQOLrYCTJOfa5uxjzT04BqQ
	YVikqoE9OMKWVHX73HPGbXQP4JfDUqykq8Mhi/CJUuVKdtNq3U0z6mI684ppqZU6enbWluUqQdu
	lLnbslvE/rG0yCgHN0zkDG66n54knTwXE2uCQh89hp0eDHjrwTj7cUSLbktCJZjfLTBOKBTx8Av
	aTnTNC6fMRKfSzhfISfmMVBH6qo6un91xTrNrjaqp/pYnevzNiFfvpiXMoDXyEG/w0HzX3aF3ok
	mGXavVStc90jwyMJK8cExVct+b9G4o1g411R2+qJWIm/n1R9qIhyYhj7KqtBDs9YwQ+VU8Mhp+z
	TWhG8wulc74pCh+NjNwtTmOPPEYgXmWBoaARSLBSpoQmyACjumRJhv9ifsM0qC8oy/V5DZzp/+y
	mEEiL5q48XtBztfUiOw==
X-Received: by 2002:a05:600d:1c:b0:4bd:980a:6aae with SMTP id 5b1f17b1804b1-4bd9e0ec16cmr26577425e9.28.1797514878374;
        Thu, 17 Dec 2026 05:41:18 -0800 (PST)
Received: from localhost (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4ea5848ad47sm14197612f8f.4.2026.12.17.05.41.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:41:17 -0800 (PST)
From: Nikolay Aleksandrov <razor@blackwall.org>
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Mykola Lysenko <mykolal@meta.com>,
	Willem de Bruijn <willemb@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Nikolay Aleksandrov <razor@blackwall.org>
Subject: [PATCH bpf-next v3 10/12] bpftool: show XDP multi attachments
Date: Thu, 17 Dec 2026 15:41:00 +0200
Message-ID: <20261217134102.1002987-11-razor@blackwall.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217134102.1002987-1-razor@blackwall.org>
References: <20261217134102.1002987-1-razor@blackwall.org>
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

Show the attach type and mode of XDP links, and list XDP multi
attachments per device in execution order in bpftool net. Leave devices
with only multi links out of the xdp section, which would otherwise show
them without a program.

For example, with a native legacy program and three native multi links
on veth0, xdp_monitor attached last with BPF_F_BEFORE xdp_ddos, and a
generic multi link on veth1:

  $ bpftool net show
  xdp:
  veth0(12) driver id 13

  xdp_multi:
  veth1(11) xdp_ingress xdp_sample prog_id 12 link_id 6
  veth0(12) xdp_ingress xdp_monitor prog_id 9 link_id 5
  veth0(12) xdp_ingress xdp_ddos prog_id 10 link_id 3
  veth0(12) xdp_ingress xdp_lb prog_id 11 link_id 4
  [...]

  $ bpftool link show
  [...]
  5: xdp  prog 9
          ifindex veth0(12)  attach_type xdp_ingress  mode driver
          pids loader(340)
  6: xdp  prog 12
          ifindex veth1(11)  attach_type xdp_ingress  mode generic
          pids loader(340)

Signed-off-by: Nikolay Aleksandrov <razor@blackwall.org>
---
v2:
 - List only the multi links, now that the query reports neither the
   legacy program nor a mode. bpftool link show reports the mode
   (Alexei)

Notes to Sashiko:
 - An ifindex reused between the netlink dump and the query can show a
   new device's links under the old name. Pre-existing display race,
   same as __show_dev_tc_bpf() for tcx and netkit.
---
 .../bpftool/Documentation/bpftool-link.rst    |  5 +++
 .../bpf/bpftool/Documentation/bpftool-net.rst | 17 ++++++----
 tools/bpf/bpftool/link.c                      | 34 +++++++++++++++++--
 tools/bpf/bpftool/net.c                       |  7 ++++
 tools/bpf/bpftool/netlink_dumper.c            |  3 +-
 5 files changed, 56 insertions(+), 10 deletions(-)

diff --git a/tools/bpf/bpftool/Documentation/bpftool-link.rst b/tools/bpf/bpftool/Documentation/bpftool-link.rst
index 6f09d4405ed8..6b5db55bbac7 100644
--- a/tools/bpf/bpftool/Documentation/bpftool-link.rst
+++ b/tools/bpf/bpftool/Documentation/bpftool-link.rst
@@ -41,6 +41,11 @@ bpftool link { show | list } [*LINK*]
     Output will start with link ID followed by link type and zero or more named
     attributes, some of which depend on type of link.
 
+    XDP links report their attach type and, while attached, their interface
+    and mode on kernels that supply this information. Multi links use the
+    **xdp_ingress** attach type. Use **bpftool net show** to see a multi
+    link's position in the chain.
+
     Since Linux 5.8 bpftool is able to discover information about processes
     that hold open file descriptors (FDs) against BPF links. On such kernels
     bpftool will automatically emit this information as well.
diff --git a/tools/bpf/bpftool/Documentation/bpftool-net.rst b/tools/bpf/bpftool/Documentation/bpftool-net.rst
index 22da07087e42..57ce481c4f70 100644
--- a/tools/bpf/bpftool/Documentation/bpftool-net.rst
+++ b/tools/bpf/bpftool/Documentation/bpftool-net.rst
@@ -50,13 +50,16 @@ bpftool net { show | list } [ dev *NAME* ]
     tools, e.g., iproute2.
 
     The current output will start with all xdp program attachments, followed by
-    all tcx, netkit, then tc class/qdisc bpf program attachments, then
-    flow_dissector and finally netfilter programs. Both xdp programs and
-    tcx/netkit/tc programs are ordered based on ifindex number. If multiple bpf
-    programs attached to the same networking device through **tc**, the order
-    will be first all bpf programs attached to tcx, netkit, then tc classes,
-    then all bpf programs attached to non clsact qdiscs, and finally all bpf
-    programs attached to root and clsact qdisc.
+    xdp multi attachments, all tcx, netkit, then tc class/qdisc bpf program
+    attachments, then flow_dissector and finally netfilter programs. Both xdp
+    programs and tcx/netkit/tc programs are ordered based on ifindex number. If
+    multiple bpf programs attached to the same networking device through **tc**,
+    the order will be first all bpf programs attached to tcx, netkit, then tc
+    classes, then all bpf programs attached to non clsact qdiscs, and finally
+    all bpf programs attached to root and clsact qdisc.
+
+    XDP multi attachments are listed in execution order. A legacy program that
+    runs after them is shown in the xdp section.
 
 bpftool net attach *ATTACH_TYPE* *PROG* dev *NAME* [ overwrite | prepend ]
     Attach bpf program *PROG* to network interface *NAME* with type specified
diff --git a/tools/bpf/bpftool/link.c b/tools/bpf/bpftool/link.c
index 546b9e257ce7..0e987c166fb0 100644
--- a/tools/bpf/bpftool/link.c
+++ b/tools/bpf/bpftool/link.c
@@ -3,6 +3,7 @@
 
 #include <errno.h>
 #include <linux/err.h>
+#include <linux/if_link.h>
 #include <linux/netfilter.h>
 #include <linux/netfilter_arp.h>
 #include <linux/perf_event.h>
@@ -579,6 +580,20 @@ show_perf_event_event_json(struct bpf_link_info *info, json_writer_t *wtr)
 		free((void *)perf_config);
 }
 
+static const char *xdp_mode_name(__u32 mode)
+{
+	switch (mode) {
+	case XDP_FLAGS_SKB_MODE:
+		return "generic";
+	case XDP_FLAGS_DRV_MODE:
+		return "driver";
+	case XDP_FLAGS_HW_MODE:
+		return "offload";
+	default:
+		return NULL;
+	}
+}
+
 static int show_link_close_json(int fd, struct bpf_link_info *info)
 {
 	struct bpf_prog_info prog_info;
@@ -641,9 +656,17 @@ static int show_link_close_json(int fd, struct bpf_link_info *info)
 		jsonw_uint_field(json_wtr, "map_id", info->sockmap.map_id);
 		show_link_attach_type_json(info->sockmap.attach_type, json_wtr);
 		break;
-	case BPF_LINK_TYPE_XDP:
+	case BPF_LINK_TYPE_XDP: {
+		const char *mode = xdp_mode_name(info->xdp.mode);
+
 		show_link_ifindex_json(info->xdp.ifindex, json_wtr);
+		if (info->xdp.attach_type)
+			show_link_attach_type_json(info->xdp.attach_type,
+						   json_wtr);
+		if (mode)
+			jsonw_string_field(json_wtr, "mode", mode);
 		break;
+	}
 	case BPF_LINK_TYPE_STRUCT_OPS:
 		jsonw_uint_field(json_wtr, "map_id",
 				 info->struct_ops.map_id);
@@ -1087,10 +1110,17 @@ static int show_link_close_plain(int fd, struct bpf_link_info *info)
 		printf("map_id %u  ", info->sockmap.map_id);
 		show_link_attach_type_plain(info->sockmap.attach_type);
 		break;
-	case BPF_LINK_TYPE_XDP:
+	case BPF_LINK_TYPE_XDP: {
+		const char *mode = xdp_mode_name(info->xdp.mode);
+
 		printf("\n\t");
 		show_link_ifindex_plain(info->xdp.ifindex);
+		if (info->xdp.attach_type)
+			show_link_attach_type_plain(info->xdp.attach_type);
+		if (mode)
+			printf("mode %s  ", mode);
 		break;
+	}
 	case BPF_LINK_TYPE_KPROBE_MULTI:
 		show_kprobe_multi_plain(info);
 		break;
diff --git a/tools/bpf/bpftool/net.c b/tools/bpf/bpftool/net.c
index dba28755d284..5bdf1e90ea90 100644
--- a/tools/bpf/bpftool/net.c
+++ b/tools/bpf/bpftool/net.c
@@ -85,6 +85,7 @@ static const char * const attach_loc_strings[] = {
 	[BPF_TCX_EGRESS]		= "tcx/egress",
 	[BPF_NETKIT_PRIMARY]		= "netkit/primary",
 	[BPF_NETKIT_PEER]		= "netkit/peer",
+	[BPF_XDP_INGRESS]		= "xdp_ingress",
 };
 
 const size_t net_attach_type_size = ARRAY_SIZE(attach_type_strings);
@@ -967,6 +968,12 @@ static int do_show(int argc, char **argv)
 	NET_END_ARRAY("\n");
 
 	if (!ret) {
+		NET_START_ARRAY("xdp_multi", "%s:\n");
+		for (i = 0; i < dev_array.used_len; i++)
+			__show_dev_tc_bpf(&dev_array.devices[i],
+					  BPF_XDP_INGRESS);
+		NET_END_ARRAY("\n");
+
 		NET_START_ARRAY("tc", "%s:\n");
 		for (i = 0; i < dev_array.used_len; i++) {
 			show_dev_tc_bpf(&dev_array.devices[i]);
diff --git a/tools/bpf/bpftool/netlink_dumper.c b/tools/bpf/bpftool/netlink_dumper.c
index 0a3c7e96c797..6006ba0848cb 100644
--- a/tools/bpf/bpftool/netlink_dumper.c
+++ b/tools/bpf/bpftool/netlink_dumper.c
@@ -39,7 +39,8 @@ static int do_xdp_dump_one(struct nlattr *attr, unsigned int ifindex,
 		return 0;
 
 	mode = libbpf_nla_getattr_u8(tb[IFLA_XDP_ATTACHED]);
-	if (mode == XDP_ATTACHED_NONE)
+	if (mode == XDP_ATTACHED_NONE ||
+	    (mode != XDP_ATTACHED_MULTI && !tb[IFLA_XDP_PROG_ID]))
 		return 0;
 
 	NET_START_OBJECT;
-- 
2.47.3

