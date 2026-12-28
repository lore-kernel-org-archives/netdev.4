Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798458222;
	b=YJcYzX9oGP0oEU8s/x4UAeffSike2YyCq+eHAZ5sseefvWRazMdmMHV75IkBi7Du0f5Q
	 117V8VXMYEBnn4X4kQQlkGxEfjGbHzDX9RLVATQpcr0jYgTeuKib1Zps/KfE/gZ9Ygfhv
	 IWASThvSU949Ga+8a4L22NzbUXmvXGzUvof7JQXyY+Sy+gbtltlOdnlJjxP/Fn/289z8K
	 y1Y0aj5S1XX/MW8B50XJYMm+p686GS0DT8oSAIauLYotcRE3hblzlMoqP9557rGKDN59W
	 g4FfasfbCFnOS7D0LcLXTDjxS/JVYJWSLVr/oW4+CXJQvBOf9Yu7eMfpA1kvO1UZ71g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798458222;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=XFi9Y/tGavPspUSi3zLv5d1cfhiphoDU8QWdVnOUamQ=;
	b=HV9CiozGw/L5awW2RmJGhRu7aboOO9J+Hnt7NvvQzL3CGZ1CwX6usUPSlAFkUTL2h9P4
	 aJpg9uILBsJLdGRFAZ6eRn9lTC7qJAFcRTSAShVsdSm/1+qTfODOSGK9dQGxIEXMe3X7k
	 iWZbF/PyIoe0EdW42kqeiVEfLQw2Fm2YubdE7Qypj/U0vjOMLAtePumT2BBdjD68RVhkI
	 nXQ5oCmfNOrxfet4IdCb17k4Pgh0FdHXCt85728M41UhdHPmnMDdCj+yaX/wmMdfJWrel
	 mAZ11Uxekz/eR5NGnknsa26tE1xMX8jC7UDCb/OsYbBhGP/PSkuzGUePqC29OTDAovA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AW1mRE1+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64168606A31F
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 11:43:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AW1mRE1+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 623E01F000DA;
	Mon, 28 Dec 2026 11:43:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798458222;
	bh=XFi9Y/tGavPspUSi3zLv5d1cfhiphoDU8QWdVnOUamQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=AW1mRE1+MuA3KNXldVACTP6ZEuGF6OGdmiSB1RY0B8SwR2D1wnF8ABvJtTKI48X8d
	 iSVj9fjEnw7TAopCQpGgiKmH+THuiBZBmE27+FqiUu89wHOdVIFVx+FN1dogXJNViL
	 ZSkFyUglSb8zLaxNBjZ2hXPQwoi6K4nERg97BsexEQc6Ri1MKYxA4qK9KEsrDV265A
	 cfqVIio/SwrZ9JuafvFkPMB8RzXsPxuwkD417jzgNvsCZnWXfht82HfOiMx/LSILvn
	 QgjMAoz2bD+j2mgNDJmXIjhCFU35bEfhZYb9lbNSTO9pSEdpi9ZDSHjYE/5s+YSt3r
	 BMM/LikzUfVxg==
Subject: Re: [PATCH net] openvswitch: check key->eth.type in execute_dec_ttl()
From: netdev-bot+sashiko@kernel.org
To: zong.carry@gmail.com
Cc: aconole@ovn.org, echaudron@ovn.org, i.maximets@ovn.org,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, netdev@vger.kernel.org,
 dev@openvswitch.org
Date: Mon, 28 Dec 2026 11:43:40 +0000
Message-ID: <179845822092.179043.813218919917208472@kernel.org>
In-Reply-To: <20261224113636.647440-1-zong.carry@gmail.com>
References: <20261224113636.647440-1-zong.carry@gmail.com>
X-sashiko-severity: High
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 1 (1) · Medium: 1 (2) · Low: 0 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The new is_flow_key_valid() check before execute_dec_ttl() in
  do_execute_actions() (net/openvswitch/actions.c:1480) assumes that a…
- [Medium] The new ovs_flow_key_update() call before execute_dec_ttl()
  (net/openvswitch/actions.c:1481) moves a correct network_header to the…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the stale
  network_header hazard that the commit message describes for dec_ttl is…
- [Medium] This problem wasn't introduced by this patch, but the IPv6
  branch of execute_dec_ttl() (net/openvswitch/actions.c:1232)…
- [Medium] This problem wasn't introduced by this patch, but
  test_dec_ttl() in…
- [Low] This problem wasn't introduced by this patch, but the kernel-doc
  for key_extract() (net/openvswitch/flow.c:921-922) says skb->protocol…

--

openvswitch: check key->eth.type in execute_dec_ttl()

This commit makes execute_dec_ttl() dispatch on key->eth.type instead of
skb->protocol, so that double-tagged IPv4 and IPv6 packets have their TTL or
hop limit decremented. It also refreshes the flow key with
ovs_flow_key_update() before dec_ttl when the key has been invalidated by an
earlier action.

> diff --git a/net/openvswitch/actions.c b/net/openvswitch/actions.c
> index c8503901c953a..ab4be79395a08 100644
> --- a/net/openvswitch/actions.c
> +++ b/net/openvswitch/actions.c
> @@ -1216,7 +1216,7 @@ static int execute_dec_ttl(struct sk_buff *skb, struct sw_flow_key *key)
>  {
>  	int err;
>  
> -	if (skb->protocol == htons(ETH_P_IPV6)) {
> +	if (key->eth.type == htons(ETH_P_IPV6)) {

[Severity: Low]
This isn't a bug introduced by this patch, but could the kernel-doc for
key_extract() in net/openvswitch/flow.c be corrected as well? It says:

 *    - skb->protocol: the type of the data starting at skb->network_header.
 *      Equals to key->eth.type.

That doesn't hold for packets with an inner VLAN tag, where key_extract()
does:

	if (key->eth.cvlan.tci & htons(VLAN_CFI_MASK))
		skb->protocol = key->eth.cvlan.tpid;
	else
		skb->protocol = key->eth.type;

The new dispatch in execute_dec_ttl() relies on these two values being
different for double-tagged packets.

>  		struct ipv6hdr *nh;
>  
>  		err = skb_ensure_writable(skb, skb_network_offset(skb) +
> @@ -1230,7 +1230,7 @@ static int execute_dec_ttl(struct sk_buff *skb, struct sw_flow_key *key)
>  			return -EHOSTUNREACH;
>  
>  		key->ip.ttl = --nh->hop_limit;

[Severity: Medium]
This is a pre-existing issue, but should the IPv6 branch of execute_dec_ttl()
in net/openvswitch/actions.c also adjust skb->csum when skb->ip_summed is
CHECKSUM_COMPLETE?

IPv6 has no header checksum to cancel out the hop_limit change, so skb->csum
is stale after the decrement. set_ipv6_ttl() in the same file handles this:

	if (skb->ip_summed == CHECKSUM_COMPLETE)
		csum_replace(&skb->csum, (__force __wsum)(nh->hop_limit << 8),
			     (__force __wsum)(new_ttl << 8));
	nh->hop_limit = new_ttl;

If a NIC delivers an IPv6 packet with CHECKSUM_COMPLETE and it goes through
dec_ttl to an internal port, internal_dev_recv() only adjusts for the
Ethernet header. Validation against skb->csum would then fail,
__skb_checksum_complete() would fall back to a software sum, and
netdev_rx_csum_fault() would report a hardware checksum failure.

Untagged and single-tagged IPv6 are already affected. With the new condition,
double-tagged IPv6 packets reach this line too, where previously they skipped
the branch and kept a valid skb->csum.

> -	} else if (skb->protocol == htons(ETH_P_IP)) {
> +	} else if (key->eth.type == htons(ETH_P_IP)) {

[Severity: Medium]
This isn't a bug introduced by this patch, but would it make sense to extend
test_dec_ttl() in tools/testing/selftests/net/openvswitch/openvswitch.sh to
cover this change?

The test is described as "dec_ttl decrements IP TTL", but it only requires
one default-TTL ping to succeed and one ping with -t 1 to fail. Both checks
would still pass if execute_dec_ttl() kept its ttl <= 1 check and stopped
decrementing the TTL.

The flows it installs are untagged eth_type(0x0800), where skb->protocol and
key->eth.type are equal, so the result is the same with and without this
patch. There is no QinQ or IPv6 variant.

>  		struct iphdr *nh;
>  		u8 old_ttl;
>  
> @@ -1477,6 +1477,11 @@ static int do_execute_actions(struct datapath *dp, struct sk_buff *skb,
>  		}
>  
>  		case OVS_ACTION_ATTR_DEC_TTL:
> +			if (!is_flow_key_valid(key)) {

[Severity: High]
Can the key be marked valid here in do_execute_actions()
(net/openvswitch/actions.c) while this skb's network_header is still stale?

Consider an untagged IPv4 packet with these actions:

    push_vlan(30), push_vlan(20), sample(100%, recirc(X)), dec_ttl, output

actions_may_change_flow() treats OVS_ACTION_ATTR_RECIRC as not changing the
flow, so validate_and_copy_sample() sets arg.exec and sample() passes
clone_flow_key = false. The skb is then cloned but the key is shared:

push_vlan(20)
    invalidate_flow_key(key)
    skb_vlan_push()
        skb->network_header -= VLAN_HLEN;

sample()
    clone_execute()
        skb = last ? skb : skb_clone(skb, GFP_ATOMIC);
        clone = clone_flow_key ? clone_key(key) : key;
        do_execute_actions(clone skb, shared key)
            execute_recirc()
                ovs_flow_key_update()    <- fixes the cloned skb and clears
                                            SW_FLOW_KEY_INVALID in the
                                            shared key

dec_ttl
    is_flow_key_valid(key) is true, so no refresh
    execute_dec_ttl(original skb)

The original skb's network_header still points at the in-band VLAN TCI, 4
bytes before the IP header, but key->eth.type is ETH_P_IP so the IPv4 branch
is taken.

Would nh->ttl-- then decrement the high byte of the real IP ID, and
csum_replace2() rewrite the real frag_off? If the high byte of the ID is 0 or
1, it looks like -EHOSTUNREACH is returned for a packet whose TTL has not
expired. For IPv6, hop_limit would alias the low byte of the flow label.

Before this patch the same sequence was a no-op, because the original
skb->protocol was still the VLAN TPID. The same question applies after
pop_nsh or pop_mpls to an Ethernet payload, and to a non-last clone() or
check_pkt_len() containing only recirc.

Could the key be cloned when it is invalid, so that a nested recirc can't
clear the invalid bit for the caller's skb?

> +				err = ovs_flow_key_update(skb, key);

[Severity: Medium]
Is this refresh in do_execute_actions() (net/openvswitch/actions.c) safe
after pop_eth on an 802.3 frame that carries IP over LLC/SNAP?

On initial extraction, parse_ethertype() consumes the 8-byte LLC/SNAP header
and returns the inner EtherType, so network_header points at the real IP
header. skb_eth_pop() then removes only ETH_HLEN bytes, which leaves the
LLC/SNAP header at skb->data.

pop_eth() sets key->mac_proto to MAC_PROTO_NONE and invalidates the key, so a
following dec_ttl now reaches this branch of key_extract():

	if (ovs_key_mac_proto(key) == MAC_PROTO_NONE) {
		...
		skb_reset_network_header(skb);
		key->eth.type = skb->protocol;

network_header moves from the IP header to the LLC/SNAP header, while
key->eth.type still says IP.

Does execute_dec_ttl() then decrement the real IPv4 version/IHL byte (0x45)
as the TTL, and modify tot_len as the checksum? For IPv6 it would be the low
byte of the SNAP EtherType that is decremented.

The real TTL is left unchanged and expiry is never detected. Before this
patch, dec_ttl used the preserved offset and changed the real TTL. The L3
output already had the LLC/SNAP header in front of the IP packet, but the
corrupted IP header and the missed TTL expiry look new.

> +				if (err)
> +					break;
> +			}

[Severity: High]
This is a pre-existing issue, but do the set and output paths in
net/openvswitch/actions.c need the same refresh that is being added here for
dec_ttl?

In do_execute_actions(), OVS_ACTION_ATTR_SET_MASKED and
OVS_ACTION_ATTR_SET_TO_MASKED have no is_flow_key_valid() check:

		case OVS_ACTION_ATTR_SET_MASKED:
		case OVS_ACTION_ATTR_SET_TO_MASKED:
			err = execute_masked_set_action(skb, key, nla_data(a));
			break;

With push_vlan, push_vlan, set(ipv4(...)) on an untagged flow, or a single
push_vlan followed by set(ipv4(...)) on an already tagged flow,
skb_vlan_push() has done:

	skb->network_header -= VLAN_HLEN;

ip_hdr(skb) in set_ipv4() then points at the in-band VLAN TCI. A TTL set
would overwrite the high byte of the real IP ID, and the checksum fixup in
set_ip_ttl() would rewrite the real frag_off. set_ipv6() has the same problem
with ipv6_hdr(skb).

The validator doesn't appear to reject this. For PUSH_VLAN,
__ovs_nla_copy_actions() updates vlan_tci and leaves eth_type as IP, so the
eth_type check in validate_set() passes.

The do_output()->ovs_fragment() path looks similar. It dispatches on a
possibly stale key->eth.type, and then calls ip_do_fragment() or
ip6_fragment() with network_header at the VLAN bytes.

>  			err = execute_dec_ttl(skb, key);
>  			if (err == -EHOSTUNREACH)
>  				return dec_ttl_exception_handler(dp, skb,

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261224113636.647440-1-zong.carry%40gmail.com
