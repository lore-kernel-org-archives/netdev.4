Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798461133;
	b=X0ueYaEaKjdNUYQff0NzoyrWfFbufsFGJ3SjTFa+yAHYA3XJh2nCQcULQX7l1XxPhRPa
	 O/Zjf9YmRgduBzaTnIhVI20h3h0bJioJ7JWU3uL06sN8Gn9mfMKaX9vy+liShvtsLsvEx
	 z/MJT0Egqd7A6cEWcQkkyDinEceoAL7nfNPuDrCNoAl8cUaE8SICzNdVonhOzN9RMB8Gn
	 JTNoXr/7E3n9h7xN3m7Ql564u6reNtSoMIgF2QpgGy2ZmEaMJ7ZZAGPWz4rDNQoV5S8EI
	 YEiq78DM/rhyCX7K9k4KMJtpBn97SU2LVAc238L35KIsZsx1XtlpjNahCalFpd7GgmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798461133;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Dr2rUN9cLu36MzI4SjqKp/+hiViZxQFgrD8pU33G5mQ=;
	b=KiB9uX7yDvGHzqE/h6QPUZOUMsKL33OX4awiWZe3ejPKJ71VvWC/3zCsdInOQToHyYuC
	 qLRHzU95PN+w+pLtvaB1cvh0JaqgP/rK4Y2i0mMmQ4tCDHL1OaH3erEWHZaf7cr4XHESX
	 42AAXnIpwkE2sS0vQQ7ITS6LkIIJigJvU37uJU7MqJM267MBr0e/UbdP7/iCrXUVKPDhP
	 38UAeCx3qZiqNyd+wom0w+9ocxveM4Sb/B8uhcS0B8jaAH/ahu09VyQW7N0DeGNrngN7v
	 +9Npouw51121o/x0nRW3VpzLX7o1P1y9iwiDHgSGcVi2ASoGZid78HedaPZYbPqPbXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oIroNTwK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B15D6606A699;
	Mon, 28 Dec 2026 12:32:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oIroNTwK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9851E1F000DB;
	Mon, 28 Dec 2026 12:32:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798461133;
	bh=Dr2rUN9cLu36MzI4SjqKp/+hiViZxQFgrD8pU33G5mQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=oIroNTwKmcbR3VF8ot9x/du+rb6tgG1xArGPjBayG7YgimqnEa7cX00IOM0TlJTGe
	 TV1AygmCNYiO3hgwdIiaL8Zto030G/gALoFPLh4OcNb+zVa8Ig3pam5s6LfdFxn3Bx
	 vc6X5r4aS3A/wzFbVf9npc7P/M4b9ImjhdEol+VXFt1kyjMk9XD8oApE6az7zvwfzv
	 kJr1etbGhG3/3d8r2jMn3bcy9Xkh7VKZa237/k3qBq4ApanEM9h5l4QWJdvkPTFx2t
	 ViITID3F234t9oNMkTaNqcORdsL2cFqKyZHBKBIwKVhCYvxAbBJUYDFW9AsECQX9sB
	 dByGOZDkP1CSA==
Subject:
 Re: [PATCH net 3/3] selftests: net: test IPv6 ESP UDP encapsulation offload
From: netdev-bot+sashiko@kernel.org
To: yuehaibing@huawei.com
Cc: steffen.klassert@secunet.com, herbert@gondor.apana.org.au,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, sd@queasysnail.net, yumike@google.com,
 netdev@vger.kernel.org, ipsec@lists.linux.dev
Date: Mon, 28 Dec 2026 12:32:12 +0000
Message-ID: <179846113219.179043.3822112810162242202@kernel.org>
In-Reply-To: <20261224123757.3782888-4-yuehaibing@huawei.com>
References: <20261224123757.3782888-4-yuehaibing@huawei.com>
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

Thank you for your contribution! Sashiko AI review found 13 potential
issue(s) to consider.

Critical: 0 (1) · High: 1 · Medium: 6 · Low: 6

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The commit message says the packet checks are repeated after
  disabling esp-hw-offload "to cover the CRYPTO_FALLBACK path", but…
- [Medium] kci_test_ipsec_offload_udp6() needs CONFIG_INET6_ESP and
  CONFIG_INET6_ESP_OFFLOAD, but tools/testing/selftests/net/config only…
- [Medium] kci_test_ipsec_offload_udp6() ignores the result of `echo "0"
  > /sys/bus/netdevsim/new_device` and then spins in `while [ !
- [Medium] In kci_test_ipsec_offload_udp6(), the check after `run_cmd
  ethtool -K "$dev" esp-hw-offload off` tests `$ret`, which is the…
- [Medium] kci_test_ipsec_offload_udp6() has six `return 1` paths after
  netdevsim0 is created, and none of them performs any teardown.
- [Medium] kci_ipsec_offload_udp6_capture() runs tcpdump with `-c 1` and
  the filter `ip6 proto 17 or ip6 proto 50`, which matches any IPv6 UDP…
- [Medium] kci_ipsec_offload_udp6_capture() creates the capture file as
  root with mktemp (mode 0600) and passes it to `tcpdump -w` without `-Z…
- [Low] kci_test_ipsec_offload_udp6() runs in the caller's network
  namespace and issues unrestricted `ip -6 x s flush` and `ip -6 x p…
- [Low] The fallback phase of kci_test_ipsec_offload_udp6() does not
  verify that the packet took the CRYPTO_FALLBACK path.
- [Low] kci_test_ipsec_offload_udp6() turns off only `esp-hw-offload`
  before the fallback phase.
- [Low] kci_test_ipsec_offload_udp6() does not check `ip -6 addr add`,
  `ip link set up` or `ip -6 neigh add`, and…
- [Low] kci_test_ipsec_offload_udp6() runs `rmmod esp6_offload` right
  after flushing the XFRM state and policy.
- [Low] kci_ipsec_offload_udp6_capture() waits up to 5 seconds for
  tcpdump to print "listening on", but it sends its single ping even if…

Pre-existing issues:
- [Critical] This problem wasn't introduced by this patch, but
  esp6_xmit() reuses AEAD nonces on the software crypto fallback path.

--

selftests: net: test IPv6 ESP UDP encapsulation offload

This commit adds a rtnetlink selftest for IPv6 ESP crypto offload with UDP
encapsulation on a netdevsim device. It sends an ICMPv6 echo request and
checks the outer UDP next-header, the ports, and the ESP SPI and sequence
number. The same packet checks are repeated with esp-hw-offload disabled.

> diff --git a/tools/testing/selftests/net/rtnetlink.sh b/tools/testing/selftests/net/rtnetlink.sh
> index 4843d474538f4..93b5f6d6ebefa 100755
> --- a/tools/testing/selftests/net/rtnetlink.sh
> +++ b/tools/testing/selftests/net/rtnetlink.sh

[ ... ]

> @@ -964,6 +965,186 @@ EOF
>  	end_test "PASS: ipsec_offload"
>  }
>  
> +kci_ipsec_offload_udp6_capture()
> +{

[ ... ]

> +	tcpdump -i "$dev" -nn -e -vv -c 1 -w "$capfile" \
> +		'ip6 proto 17 or ip6 proto 50' 2>"$errfile" &
> +	tpid=$!

[Severity: Medium]
Can unrelated IPv6 UDP traffic end this capture before the ping is sent?

The filter in kci_ipsec_offload_udp6_capture() matches any IPv6 UDP packet on
the device, and -c 1 stops at the first match. The device is brought up in
the namespace the script runs in, so a host daemon may send mDNS, LLMNR or
DHCPv6 on it after tcpdump starts listening but before the ping.

In that case the ESP-in-UDP packet is missed, the later greps run on the
wrong packet, and the test reports "bad UDP/ESP packet" although the kernel
behaved correctly.

Would filtering on host $src and host $dst, or running in a private
namespace, avoid this?

[Severity: Medium]
Does this tcpdump invocation in kci_ipsec_offload_udp6_capture() need
-Z root?

The capture file is created by root with mktemp, so its mode is 0600. If
tcpdump is built with --with-user and drops privileges before opening the
savefile without keeping CAP_DAC_OVERRIDE, it can't write to $capfile and
exits. This depends on the tcpdump build and was not confirmed here.

broadcast_ether_dst.sh in the same directory already passes the option:

    tcpdump -i link0 -c 1 -w "${CAPFILE}" -Z root icmp &> "${OUTPUT}" &

It was added there by commit b8613e979200 ("selftests: net: fix file owner
for broadcast_ether_dst test").

Whatever the cause, a tcpdump startup failure is not noticed here. The ping
is still sent, $errfile is deleted, and the caller reports a bad packet
instead of a capture failure.

> +
> +	for i in $(seq 1 50); do
> +		grep -q "listening on" "$errfile" && break
> +		sleep 0.1
> +	done
> +
> +	ping -6 -I "$dev" -c 1 -W 1 "$dst" >/dev/null 2>&1 || true

[Severity: Low]
What happens if the 50 iterations finish without "listening on" showing up?

kci_ipsec_offload_udp6_capture() appears to fall through and send its only
ping anyway. If tcpdump is slow to start or has already exited, the packet is
missed. It can't be retried either, because the test requires seq=0x1 and
tx=1.

Could the helper report a capture failure when readiness is not reached?

Most other tcpdump users in this directory also pass --immediate-mode, for
example cmsg_ip.sh. Without it, delivery depends on the libpcap buffer
timeout.

> +
> +	for i in $(seq 1 20); do
> +		kill -0 "$tpid" 2>/dev/null || break
> +		sleep 0.1
> +	done

[ ... ]

> +	out=$(tcpdump -nn -e -vv -r "$capfile" 2>/dev/null)
> +	rm -f "$capfile" "$errfile"
> +
> +	echo "$out" | grep -Fq "next-header UDP (17)" || return 1
> +	echo "$out" | grep -Fq "$src.4500 > $dst.4500" || return 1
> +	echo "$out" | grep -Fq "UDP-encap: ESP(spi=$spi,seq=0x1)" || return 1
> +	return 0
> +}

[Severity: High]
The commit message says the packet checks are repeated after disabling
esp-hw-offload "to cover the CRYPTO_FALLBACK path". Can these checks in
kci_ipsec_offload_udp6_capture() notice a zero outer UDP checksum?

At the end of this series the fallback path seems to emit one. In
net/ipv6/esp6.c, esp6_output_udp_encap() clears the checksum and skips the
marker whenever xo is set for UDP_ENCAP_ESPINUDP:

    uh->check = 0;

    if (!xo || encap_type != UDP_ENCAP_ESPINUDP)
        *skb_mac_header(skb) = IPPROTO_UDP;

The condition comes from the preceding commit "esp6: fix IPv6 ESP UDP
encapsulation crypto offload". esp_output_encap_csum() still relies on that
marker:

    /* UDP encap with IPv6 requires a valid checksum */
    if (*skb_mac_header(skb) == IPPROTO_UDP) {

On the fallback path the byte tested is the first byte of the destination
MAC, which is 0x00 for the neighbour used here. The checksum is never
computed, and __udp6_lib_rcv() in net/ipv6/udp.c then drops the packet:

    if (!uh->check && !udp_get_no_check6_rx(sk))
        goto report_csum_error;

The test passes on such a packet because only the next header, the addresses
and ports, and the SPI and sequence number are checked.

Does the fallback path still need a checksum fix, and could the test reject a
zero or bad outer UDP checksum?

> +
> +kci_test_ipsec_offload_udp6()
> +{
> +	local ret=0

[ ... ]

> +	echo "0" > /sys/bus/netdevsim/new_device
> +	while [ ! -d $sysfsnet ] ; do :; done

[Severity: Medium]
Should kci_test_ipsec_offload_udp6() check the result of this write to
new_device?

In drivers/net/netdevsim/bus.c, nsim_bus_dev_new() rejects an ID that is
already in use, and new_device_store() returns that error to the writer:

    err = ida_alloc_range(&nsim_bus_dev_ids, id, id, GFP_KERNEL);
    if (err < 0)
        goto err_nsim_bus_dev_free;

If netdevsim0 already exists, for example after an early return in
kci_test_ipsec_offload() just before, the test takes over the stale device
with its old features and tx counter. It later deletes that device as well.

If creation or probe fails and no net directory appears, can this loop ever
end? It has no timeout, so it looks like it would spin until the harness
timeout.

> +	udevadm settle
> +	dev=`ls $sysfsnet`
> +
> +	ip -6 addr add $srcip/64 dev $dev nodad
> +	ip link set $dev up

[Severity: Low]
Could these two setup commands in kci_test_ipsec_offload_udp6() be checked,
along with the later ip -6 neigh add?

None of them updates ret, and kci_ipsec_offload_udp6_capture() discards every
ping error with || true. If net.ipv6.conf.default.disable_ipv6=1 applies to
the new interface, the address add fails and the test carries on.

It then reports "bad UDP/ESP packet" rather than a failed prerequisite.

> +	run_cmd ethtool -K "$dev" loopback on >/dev/null 2>&1
> +	if [ $ret -ne 0 ]; then
> +		end_test "FAIL: ipsec_offload_udp6 can't enable loopback"
> +		return 1
> +	fi

[Severity: Medium]
Does this return leave netdevsim0 behind?

kci_test_ipsec_offload_udp6() has six return 1 paths after the device is
created that skip the teardown at the end of the function:

    - can't enable loopback
    - missing debugfs directory
    - missing ipsec file
    - can't create SA
    - can't disable hw offload
    - can't create fallback SA

Depending on the path, netdevsim0 with its address and neighbour, the XFRM
policy, and the netdevsim and esp6_offload modules can all be left in place.

On a rerun the new_device write then fails, and the stale device is reused
with its old feature flags and tx counter. That makes the "SA count=1 tx=1"
check unreliable.

Would a cleanup helper called on every exit after device creation work here?

[ ... ]

> +	ip -6 x s flush ; ip -6 x p flush

[Severity: Low]
Can this remove XFRM entries that don't belong to the test?

kci_test_ipsec_offload_udp6() runs in the caller's namespace and flushes here,
between the two phases, and at cleanup. In net/xfrm/xfrm_user.c the flushes
are scoped only by namespace and protocol or policy type:

    err = xfrm_state_flush(net, p->proto, true);
    err = xfrm_policy_flush(net, type, true);

The -6 option doesn't limit them, so running only this case with
-t kci_test_ipsec_offload_udp6 also removes unrelated IPv4 states and
main-type policies.

kci_test_ipsec() and kci_test_ipsec_offload() already do the same flush, so
the added exposure is limited to running this case on its own.

Could the test use a private namespace, or delete only its own SPI 9 and 10
entries?

> +
> +	run_cmd ip -6 x p add dir out src $srcip/128 dst $dstip/128 \
> +	    tmpl proto esp src $srcip dst $dstip spi 9 \
> +	    mode transport reqid 42
> +
> +	run_cmd ip -6 x s add proto esp src $srcip dst $dstip spi 9 \
> +	    mode transport reqid 42 $algo sel src $srcip/128 dst $dstip/128 \
> +	    encap espinudp 4500 4500 0.0.0.0 offload dev $dev dir out
> +
> +	if [ $ret -ne 0 ]; then
> +		end_test "FAIL: ipsec_offload_udp6 can't create SA"
> +		return 1
> +	fi

[Severity: Medium]
Will this SA creation succeed on a kernel built from the net selftest config?

tools/testing/selftests/net/config only enables the IPv4 options:

    CONFIG_INET_ESP=y
    CONFIG_INET_ESP_OFFLOAD=y

INET6_ESP_OFFLOAD is default n in net/ipv6/Kconfig. Without it,
xfrm_dev_state_add() in net/xfrm/xfrm_device.c rejects the SA:

    if (!x->type_offload) {
        NL_SET_ERR_MSG(extack, "Type doesn't support offload");
        dev_put(dev);
        return -EINVAL;
    }

kci_test_ipsec_offload_udp6() then reports a hard failure without reaching
esp6_xmit(), and the whole rtnetlink.sh run fails because the case is in
ALL_TESTS.

Should CONFIG_INET6_ESP=y and CONFIG_INET6_ESP_OFFLOAD=y be added to the
config file, and could the test return $ksft_skip when support is missing?

[ ... ]

> +	run_cmd ethtool -K "$dev" esp-hw-offload off >/dev/null 2>&1

[Severity: Low]
Should esp-tx-csum-hw-offload be turned off here as well?

nsim_ipsec_init() in drivers/net/netdevsim/ipsec.c enables both
NETIF_F_HW_ESP and NETIF_F_HW_ESP_TX_CSUM, and this command in
kci_test_ipsec_offload_udp6() clears only the first. xfrm_api_check() in
net/xfrm/xfrm_device.c treats the remaining combination as invalid:

    if ((dev->features & NETIF_F_HW_ESP_TX_CSUM) &&
        !(dev->features & NETIF_F_HW_ESP))
        return NOTIFY_BAD;

ethtool still succeeds because the notifier result is ignored, so the
fallback phase runs in a feature state the xfrm core rejects. No crash or
wrong packet was found from this alone.

> +	if [ $ret -ne 0 ]; then
> +		end_test "FAIL: ipsec_offload_udp6 can't disable hw offload"
> +		return 1
> +	fi

[Severity: Medium]
Is $ret the right value to test here?

In kci_test_ipsec_offload_udp6() it holds the accumulated status of the whole
test, not the ethtool result. check_err() only assigns ret while it is 0 and
never clears it.

Four earlier checks call check_err 1 and continue: SA offload missing from
list output, bad UDP/ESP packet, packet not transmitted, and SA not removed
from driver.

After any of those, this branch is taken even though ethtool succeeded. The
test prints "can't disable hw offload", skips the fallback phase, and returns
without cleanup.

The "can't create fallback SA" check below has the same problem. Since
run_cmd returns the status of the individual command, would
if ! run_cmd ... work for both?

[ ... ]

> +	if ! kci_ipsec_offload_udp6_capture "$dev" "$srcip" "$dstip" \
> +	     "0x0000000a"; then
> +		check_err 1
> +		end_test "FAIL: ipsec_offload_udp6 bad fallback UDP/ESP packet"
> +	fi

[Severity: Low]
How does the fallback phase of kci_test_ipsec_offload_udp6() know that the
packet took the CRYPTO_FALLBACK path?

The first phase checks the offload registration and the netdevsim tx counter.
This one checks only that the SA was created and that the captured headers
match. Ordinary esp6_output(), continued hardware offload and CRYPTO_FALLBACK
all produce the same next header, ports, SPI and sequence number.

The fallback path is taken in the current tree, so this is only a gap in what
the test can detect later.

nsim_ipsec_tx() in drivers/net/netdevsim/ipsec.c doesn't count packets
finished in software:

    if (!sp)
        return true;

Could the test check that the second SA is registered for offload and that
tx= does not advance?

> +
> +	ip -6 x s flush
> +	ip -6 x p flush
> +
> +	! "$esp6_offload_probed_default" && lsmod | grep -q esp6_offload && rmmod esp6_offload

[Severity: Low]
Can this rmmod in kci_test_ipsec_offload_udp6() fail with "module is in use"
when esp6_offload is built as a module?

The state flush doesn't drop the module reference synchronously. In
net/xfrm/xfrm_state.c the release goes through the GC worker:

    __xfrm_state_destroy()
        schedule_work(&xfrm_state_gc_work)

    xfrm_state_gc_task()
        synchronize_rcu()
        xfrm_state_gc_destroy()
            xfrm_unset_type_offload()

If rmmod runs before the grace period ends, the module stays loaded. The
result is neither checked nor retried.

> +	echo 0 > /sys/bus/netdevsim/del_device
> +	$probed && rmmod netdevsim
> +
> +	if [ $ret -ne 0 ]; then
> +		end_test "FAIL: ipsec_offload_udp6"
> +		return 1
> +	fi
> +	end_test "PASS: ipsec_offload_udp6"
> +}

[Severity: Critical]
This is a pre-existing issue and was not introduced by this patch, but does
esp6_xmit() in net/ipv6/esp6_offload.c reuse an AEAD nonce on the software
crypto fallback path?

For GSO segments, xo->seq.low is incremented before it is used to build
esp.seqno, which is the IV input:

    if (xo->flags & XFRM_GSO_SEGMENT) {
        esph->seq_no = htonl(seq);

        if (!skb_is_gso(skb))
            xo->seq.low++;
    ...
    esp.seqno = cpu_to_be64(xo->seq.low + ((u64)xo->seq.hi << 32));

With a GSO packet of n segments followed by a non-GSO packet on the same SA:

    xfrm_replay_overflow_offload()
        xo->seq.low = oseq + 1, then oseq advances by n

    last GSO segment in esp6_xmit()
        wire sequence oseq + n, esp.seqno oseq + n + 1

    next non-GSO packet in esp6_xmit()
        wire sequence oseq + n + 1, esp.seqno oseq + n + 1

Here oseq is the value before the GSO packet. esp6_output_tail() copies
esp.seqno into the IV, so with rfc4106(gcm(aes)) and seqiv both packets use
the same nonce under one key. That exposes the XOR of the two plaintexts and
weakens the GHASH authentication.

Device offload is not needed to reach this. xfrm_dev_offload_ok() accepts a
non-encap SA with no xso.dev if esp6_offload was loaded when the SA was
added, and esp6_xmit() then falls back to software.

The IPv4 counterpart esp_xmit() uses the saved value:

    esp.seqno = cpu_to_be64(seq + ((u64)xo->seq.hi << 32));

Should esp6_xmit() do the same? The IPv6 line dates from commit 3dca3f38cfb8.
The new selftest sends one ICMPv6 packet per SA, so it can't detect this.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261224123757.3782888-1-yuehaibing%40huawei.com
